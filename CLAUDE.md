# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

R project template (not an R package — no `DESCRIPTION`/`NAMESPACE`). Uses `box` modules instead of package
namespaces, `uvr` for R version installation + dependency management instead of `rig`+`renv`/`packrat`, `air`
for formatting, `jarl` for linting, `ry` for static type/scope checking. `src/package_name` is a placeholder directory name meant to be renamed
per-project.

## Commands

Use `just <recipe>` (see `justfile`); run `just` alone to list recipes.

```bash
just install      # uvr r install $(cat .r-version) && uvr sync — installs R itself + deps into .uvr/library
just update       # uvr update — bump deps to latest allowed versions
just add <pkg>    # uvr add + rig proj add — keeps uvr.toml and rproj.toml in step (add-dev for dev deps)
just lint          # jarl check .
just format        # air format --check .   (drop --check to auto-fix; uses r-air if that's the installed name)
just typecheck     # ry check .
just test          # uvr run scripts/run-tests.R (R_TOOL=rig: rig run; also applies to install/update/coverage/docs-build)
just coverage      # uvr run scripts/coverage.R — covr coverage of src/package_name (pass `-- file.xml` for Cobertura)
just docs-build     # uvr run scripts/gen-rd.R + rd2qmd generate docs/reference/*.md, then `quarto render docs/` builds docs/html
just pre-commit-install   # one-time: installs pre-commit + pre-push + commit-msg hooks via prek
just pre-commit           # prek run --all-files --hook-stage pre-push
```

Run a single test file directly: `uvr run scripts/run-tests.R -- src/package_name/__tests__/test-hello.r`.

CI (`.github/workflows/ci.yml`) runs, in order: `air format --check .`, `jarl check .`, `ry check .`, the testthat suite,
then `scripts/coverage.R` with an upload to Codecov. Match that order locally before pushing.

## Architecture

**Module system (`box`), not an R package.** Code lives under `src/<pkg>/`. Each module file re-exports its
public API via `#' @export` roxygen tags and a trailing `box::export()` where needed. `__init__.r` at a
directory's root is the module's entry point and re-exports submodules with `box::use(. / submodule)`.
Import a sibling module with `box::use(. / hello)`; import a parent-relative module with `box::use(.. / hello[...])`.
There is no `library()`/`require()` for internal code — everything is `box::use()`.

**Running ad-hoc box scripts via `uvr run`.** `uvr run <script>.R` only handles finding the right R and
putting `.uvr/library` on `.libPaths()` (confirmed working with no wrapper needed, see ADR-006) — it does
*not* change how `box::use()` resolves relative paths. `.`/`..` in `box::use()` always resolve relative to
the **directory of the script file being sourced**, not the repo root and not the invoking shell's cwd
(verified directly: `box::use(./src/package_name/hello)` in a file under `scripts/` fails with "not found in
scripts"; `box::use(../src/package_name/hello)` from that same location works). So a new one-off script placed
in `scripts/` needs `../` to reach `src/package_name`, same as `__tests__/helper-module.r` does. This is why
`scripts/run-tests.R` and `scripts/gen-rd.R` both sidestep the issue — one takes a hardcoded
`"src/package_name/__tests__"` string (relative to cwd, since `just`/CI always run from repo root), the other
uses `sys.source()` directly instead of `box::use()`.

**Tests live inside the source tree**, not in a separate top-level `tests/` dir: `src/<pkg>/__tests__/`.
- `__tests__/__init__.r` is itself a box module: on load it calls `testthat::test_dir(box::file())`, so the
  test directory can be run either via `testthat::test_dir()` directly or by `box::use()`-ing it as a module.
- `__tests__/helper-module.r` does `box::use(.. / hello[...])` to pull the parent module's exports into scope
  for the tests — add an equivalent `box::use()` line here when testing a new sibling module.
- New test files follow the `test-<module>.r` naming convention testthat expects.
- Coverage (`scripts/coverage.R`, ADR-009) uses `covr::file_coverage()`: its source file is generated, one
  `box::use(package_name/<module>)` per `src/package_name/*.r` (minus `__init__.r`), so a new module is covered
  without changes. covr instruments functions of box module objects it finds there, and the tests run through
  `testthat::test_dir()`. Passing `__tests__/__init__.r` or `helper-module.r` to covr directly fails (`box::export()`
  outside a module; `..` resolved from the calling script's directory).

**`docs/` is a single hand-authored Quarto website** (`docs/_quarto.yml`, see ADR-004) that combines the root
README (`docs/index.qmd` includes it via `{{< include _readme.md >}}`), the architecture/ADR markdown
(`docs/architecture/**`, rendered natively, edit directly), and a generated API reference. Only
`docs/reference/*.md`, `docs/_readme.md`, and `docs/html/` are generated/gitignored:
`scripts/gen-rd.R` calls `box:::parse_documentation()` (the same internal doc engine `box::help()` uses) to
convert roxygen comments from `src/package_name/*.r` into `.Rd` files (excluding `__tests__` and `__init__.r`,
which is just re-export wiring, not a documented module), which `rd2qmd` then converts to plain, non-executable
`.md` (one page per documented topic — module doc + each exported function). `docs/_readme.md` is README.md
with its `<!-- badges: start/end -->` block stripped (badges are GitHub-only). `quarto render docs/` then
produces `docs/html` (deployed to GitHub Pages via `generate-docs.yml`). Don't hand-edit these generated files
— edit README.md/the roxygen comments and regenerate instead. Adding or removing a documented topic needs a
matching entry added/removed in `docs/_quarto.yml`'s sidebar (not auto-discovered there).

**Architectural Decision Records live in `docs/architecture/adr/`** (see ADR-001). Any architecturally
significant change (new tool, new convention, reversing a prior decision) should get a new ADR — copy
`template.md`, number sequentially (`NNN-verb-object.md`); status `🟡 Proposed` while still under discussion,
`🟢 Accepted` if the decision is already made. Check existing ADRs before
proposing changes that touch already-decided territory (e.g. `box` vs packages, `uvr` vs `rv`/`renv`/`packrat`).
Note: ADR-002 covers running Git hooks via `prek`, a dependency-free Rust binary. ADR-004 covers the `docs/`
site structure. ADR-006 covers `uvr` vs `rv` (superseding ADR-003) for R dependency management. ADR-007 covers
adding `ry` and running air/jarl/ry at `latest` via local `system` hooks (no pinned `rev`s). ADR-008 covers
supporting `rig proj` alongside uvr. ADR-009 covers measuring test coverage with covr.

**`ry` resolves `box::use()` (checked with ry 0.16.0).** Module objects (`hello$say_hello()`),
attached names used as values (`lapply(x, say_hello)`) and data-masked columns after a box package import
(`box::use(dplyr[filter])`) check cleanly. Importing or `$`-accessing a name a local module doesn't export, or a
misspelled *package* import (`box::use(dplyr[filtr])`), gives RY118; a missing module file (`box::use(./nomodule)`)
gives RY131. Remaining gap: ry never flags calls to unknown functions (`helo("x")`). `globals` in
`ry.toml` and `# ry: ignore[RY010]` remain for any false positive.

**`uvr` (via `uvr.toml` / `uvr.lock` / `.r-version`) manages both R itself and R dependencies** — installs the
pinned R version (`uvr r install $(cat .r-version)`) and syncs packages into `.uvr/library`. `uvr r install`
does *not* put R on `PATH`, so scripts here run through `uvr run <script>` (e.g. `scripts/run-tests.R`,
`scripts/gen-rd.R`) rather than bare `Rscript` — `uvr run` finds the right R itself, no PATH needed. A small
`uvr`-managed block in `.Rprofile` still adds `.uvr/library` to `.libPaths()` automatically for interactive/IDE
sessions that already have *some* R on `PATH` (the devcontainer symlinks the pinned R to `/usr/local/bin/R`
for exactly this). Unlike `rv`, `uvr` has native dev-only dependency support — tooling deps
(`languageserver`, `testthat`, `roxygen2`) live in `uvr.toml`'s `[dev-dependencies]`, separate from runtime
deps in `[dependencies]`. `rd2qmd` (used by `docs-build`), `air`, `jarl`, `ry`, and Git hooks (`prek`, via
`.pre-commit-config.yaml`) are standalone Rust binaries installed outside uvr — no Python/uv install required. The
air/jarl/ry hooks are `language: system`, so those binaries must be on `PATH`.

**`rig proj` is a supported alternative to uvr (ADR-008).** `rproj.toml`/`rproj.lock` list the same packages
as `uvr.toml`/`uvr.lock`; change dependencies with `just add`/`just add-dev` (or both tools' `remove`) so the two
stay in step, and keep `.r-version` and `rproj.toml`'s `r-versions` on the same R version. uvr stays the default:
CI and the devcontainer use uvr only, and `R_TOOL=rig` switches the `just` recipes. A local prek hook runs
`rig proj lock --check` when rig is installed (some distros name it `r-rig`). Don't commit rig's `.Renviron` or
`.rvenvlib/` (gitignored, written by `rig proj sync`): when present, rig's `rvenv` package loads after uvr's
`.Rprofile` block and replaces the library path, so plain R sessions use `.rvenv/lib` instead of `.uvr/library`
(`uvr run`/`rig run` each use their own library regardless).

**Releases** are automated via `release-please` (conventional commits → version bump in `uvr.toml`, `rproj.toml`, `NEWS.md`,
`.release-please-manifest.json`). Commit messages must follow Conventional Commits (enforced by a commit-msg
pre-commit hook) — this directly drives versioning, not just changelog style.

**AI-assisted commits** use the `Assisted-by:` trailer, not `Co-Authored-By:`, following the Linux kernel's
guidance on coding-assistant attribution (https://docs.kernel.org/process/coding-assistants.html) — AI tools
must not add `Signed-off-by:`, only a human can certify the DCO.
