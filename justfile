# -----------------------------------------------------------------------------
# R Project Template — Justfile
# -----------------------------------------------------------------------------
# Common developer commands. uvr is the default; set R_TOOL=rig to use rig proj
# instead (see ADR-008). Run `just <command>` (e.g., `just test`).
# -----------------------------------------------------------------------------

# Always use bash for consistency across OSes
set shell := ["bash", "-cu"]

# Upstream binary is `air`; some distros (e.g. Arch) package it as `r-air`
air := `command -v air || command -v r-air || echo air`

# Upstream binary is `rig`; some distros (e.g. Arch) package it as `r-rig`
rig := `command -v rig || command -v r-rig || echo rig`

# Project manager: `uvr` (default) or `rig`
tool := env("R_TOOL", "uvr")
run := if tool == "rig" { rig + " run" } else { "uvr run" }

# Default recipe (shown when running plain `just`)
default:
    @just --list

# Install R if needed, then sync packages, with the tool R_TOOL names
install:
    #!/usr/bin/env bash
    set -euo pipefail
    if [ "{{tool}}" = rig ]; then
        {{rig}} proj sync
    else
        uvr r install "$(cat .r-version)"
        uvr sync
    fi

# Upgrade packages to the latest versions available, with the tool R_TOOL names
update:
    #!/usr/bin/env bash
    set -euo pipefail
    if [ "{{tool}}" = rig ]; then
        {{rig}} proj lock --upgrade
        {{rig}} proj sync
    else
        uvr update
    fi

# Add runtime dependencies to both uvr.toml and rproj.toml
add +pkgs:
    uvr add {{pkgs}}
    {{rig}} proj add {{pkgs}}

# Add dev-only dependencies to both uvr.toml and rproj.toml
add-dev +pkgs:
    uvr add --dev {{pkgs}}
    {{rig}} proj add --dev {{pkgs}}

# Lint (Jarl check)
lint:
    jarl check .

# Format (Air format)
format:
    {{air}} format --check .

# Static type/scope check (ry)
typecheck:
    ry check .

# Run testthat
test:
    {{run}} scripts/run-tests.R

# Measure test coverage (covr)
coverage:
    {{run}} scripts/coverage.R

# Build docs (box's own doc parser generates .Rd, rd2qmd converts, Quarto renders the docs/ website)
docs-build:
    {{run}} scripts/gen-rd.R
    rm -rf docs/reference && mkdir -p docs/reference
    rd2qmd convert man/ -f md -o docs/reference/
    rm -rf man
    # Home page includes README minus its badges block (GitHub-only, not relevant on the docs site)
    sed '/<!-- badges: start -->/,/<!-- badges: end -->/d' README.md > docs/_readme.md
    quarto render docs/

# Install pre-commit hooks (via prek)
pre-commit-install:
    prek install \
    && prek install -t pre-push \
    && prek install --hook-type commit-msg

# Run all pre-commit hooks (via prek)
pre-commit:
    prek run --all-files --hook-stage pre-push
