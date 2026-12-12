---
tags:
  - packaging
---

# ADR-008: Support rig proj alongside uvr
| | |
| ---| ---|
| **Status** |  🟢 Accepted |
| **Created**  | 2026-12-12 |
| **Last Updated**  | 2026-12-12 |
| **Deciders** | Novica Nakov |

---

## Context

[ADR-006](006-migrate-from-rv-to-uvr.md) chose [uvr](https://github.com/nbafrank/uvr) to install R and manage the
project's packages. rig now has [`rig proj`](https://rig.r-lib.org/reference/proj.html), which does the same job
with one r-lib-maintained tool:

| This template's need | uvr | rig proj |
|---|---|---|
| Manifest | `uvr.toml` | `rproj.toml` |
| Lockfile | `uvr.lock` | `rproj.lock` (one lock for Linux, macOS, Windows and source) |
| Dev-only deps | `[dev-dependencies]` | `[dependency-groups.dev]` |
| Pin R version | `.r-version` | `[tool.rig] r-versions` in `rproj.toml` |
| Project library | `.uvr/library` | `.rvenv/lib` |
| Run a script | `uvr run script.R` | `rig run script.R` |
| Project library in plain R sessions | `.Rprofile` block | `.Renviron` block + `rvenv` package in `.rvenvlib/` |
| Stale-lock check | `uvr sync --frozen` | `rig proj lock --check`, `rig proj sync --locked` |

An earlier proposal (branch `build--migrate-uvr-to-rig`) replaced uvr with rig proj. A trial with rig 0.11.0
passed every check except Windows. Since then, uvr and rig 0.12 have both kept improving. This template exists to
show new R tooling, so showing both tools is more useful than picking one.

## Problem Statement

Can uvr and rig proj be used side by side in one project, and how?

## Options Considered

|  Option  | Description | Showcase value | Maintenance cost | Overall score | Notes |
|----------|-------------|-------------|-----------------| ----- | ------|
| **Weight**      | - | 2 | 1 | - | - |
| **uvr only (status quo)** | Keep ADR-006 as is. | ❌ | ✅ | 5 | rig users convert via `renv.lock` themselves. |
| **Replace uvr with rig proj** | The earlier proposal. | ❌ | ✅ | 5 | Same as above, the other way round. |
| **Both, uvr default, CI on uvr** | Both manifests and lockfiles committed; `R_TOOL=rig` switches `just` recipes. | ✅ | ⚠️ | 8 | Chosen. |
| **Both, CI matrix over tools** | As above, with CI testing both tools. | ✅ | ❌ | 7 | Doubles CI; projects made from the template rarely need both. |
| **One branch per tool** | `main` on uvr, a `rig` branch. | ⚠️ | ⚠️ | 6 | Branches drift; "Use this template" copies only the default branch by default. |

✅ = 3 (good), ⚠️ = 2 (acceptable), ❌ = 1 (poor)

## Decision Outcome

Support both, with uvr as the default:

* Commit `uvr.toml`/`uvr.lock`/`.r-version` and `rproj.toml`/`rproj.lock`.
* `just` recipes use uvr, or rig when `R_TOOL=rig` is set. `just add` and `just add-dev` add a package to both
  manifests, so both stay in step.
* CI and the devcontainer stay on uvr. The README shows how to switch a project's CI to rig.
* A local prek hook runs `rig proj lock --check` when rig is installed, since CI doesn't check `rproj.lock`.
* Commit uvr's `.Rprofile` block. Don't commit rig's `.Renviron` and `.rvenvlib/`: `rig proj sync` writes them.

The hooks into plain R sessions decide this split. A test with both present (uvr 0.4.9, rig 0.12.0) showed:

* `uvr run` uses `.uvr/library` and `rig run` uses `.rvenv/lib`, whatever hooks are present.
* In a plain R session, R reads `.Renviron` first, then `.Rprofile`, and attaches `R_DEFAULT_PACKAGES` last. So
  rig's `rvenv` package runs after uvr's `.Rprofile` block and replaces the library path: `.rvenv/lib` wins, even
  though uvr prints "library linked".

So whichever tool owns the plain R session is set by whether rig's `.Renviron` exists. Not committing it keeps
uvr the default; running `rig proj sync` hands plain R sessions to rig. To go back to uvr, delete `.Renviron` and
`.rvenvlib/`.

## Consequences

* Good, because the template shows both tools on the same code, and a project made from it can drop either.
* Good, because a stale `rproj.lock` is caught locally by the prek hook, and a stale `uvr.lock` by CI.
* Bad, because every dependency change touches two manifests and two lockfiles. `just add` and `just add-dev`
  handle adding; removing needs `uvr remove` and `rig proj remove`.
* Bad, because the pinned R version lives in two places: `.r-version` and `r-versions` in `rproj.toml`.
* Bad, because CI does not test the rig side, so a rig-only breakage can reach `main` when the prek hook was
  skipped.
* Risk: `rig proj` is labelled experimental, so its manifest, lockfile or CLI may change.
* Risk: with rig's `.Renviron` present, uvr's `.Rprofile` message "library linked" is wrong: the session uses
  `.rvenv/lib`.
* Note: rig defaults to admin mode, however it was installed: it installs R system-wide (`/opt/R` on Linux), and
  `rig proj sync` then uses sudo for that step. To install R into the home directory without sudo, run
  `rig config set mode user` once, or set `RIG_MODE=user`.
* Note: rig 0.12 reads `.Renviron.rig` after `~/.Renviron`, for project settings such as secrets. It is
  gitignored.

## Confirmation

Checked on Arch Linux with uvr 0.4.9 and rig 0.12.0 (user mode): `just test` and `R_TOOL=rig just test` both pass,
`rig proj lock --check` passes on the committed lock, and the rig-written `.Renviron` and `.rvenvlib/` stay out
of `git status`.

## Links

| Type | Links |
| -----| ------|
| **ADRs**   | [ADR-006](006-migrate-from-rv-to-uvr.md) (still the default tool) |
| **Docs**   | [rig proj reference](https://rig.r-lib.org/reference/proj.html), [uvr](https://github.com/nbafrank/uvr) |
| **Issues** | |
| **PRs**    | |
