---
tags:
  - testing
---

# ADR-009: Measure test coverage with covr
| | |
| ---| ---|
| **Status** |  🟢 Accepted |
| **Created**  | 2026-12-14 |
| **Last Updated**  | 2026-12-14 |
| **Deciders** | Novica Nakov |

---

## Context

The README listed test coverage as a limitation: covr did not seem to work in a project that is not an R package.
`covr::package_coverage()` does need a package, but covr 3.6.5 (2026-11-07) added support for
[box](https://klmr.me/box/) modules, which "works best with `file_coverage()`". covr 4.1.0 (2026-12-03) is the
current release.

`covr::file_coverage(source_files, test_files)` sources `source_files` into an environment, instruments the
functions it finds there, then sources `test_files`. For each box module object in that environment, covr
instruments the functions in the module's namespace.

We checked covr 4.1.0 against this repo (R 4.6.1, box from `uvr.lock`):

* A source file containing `box::use(package_name/hello)`, with `box.path` set to `src`, and a test file that
  runs `testthat::test_dir("<repo>/src/package_name/__tests__")` gives 100% coverage of `hello.r`, with both
  `say_hello` and `say_goodbye` hit. box caches modules by path, so the module that `helper-module.r` loads with
  `box::use(.. / hello[...])` is the instrumented one.
* The same run with an empty test file gives 0%, so the counts come from the tests.
* Passing `__tests__/__init__.r` as the test file fails: it calls `box::export()`, which only works inside a
  module. Passing `helper-module.r` directly fails too: box resolves its `..` from the directory of the script
  that runs covr, not from the tests directory. Running the tests through `testthat::test_dir()` avoids both.

## Problem Statement

Coverage now works with box, but needs a specific setup that a user of the template would have to discover.
Should the template measure coverage, and how?

## Options Considered

|  Option  | Description | Works with box | Effort to use | No extra service | Overall score | Notes |
|----------|-------------|----------------|---------------|------------------|---------------|-------|
| **Weight**   | - | 1 | 1 | 1 | - | |
| **A** | `scripts/coverage.R` with `file_coverage()`, `just coverage`, CI uploads Cobertura to Codecov | ✅ | ✅ | ⚠️ | 8 | Needs a Codecov account and a `CODECOV_TOKEN` secret for the upload |
| **B** | Same script and recipe, no CI upload | ✅ | ⚠️ | ✅ | 8 | Coverage is only seen when someone runs it locally |
| **C** | Keep coverage out of the template | ❌ | ❌ | ✅ | 5 | Every project rediscovers the setup above |

✅ = 3 (good), ⚠️ = 2 (acceptable), ❌ = 1 (poor)

## Decision Outcome

We will use **Option A**. A and B score the same; the upload tips it, because a coverage report in each PR and a
README badge is what makes coverage get looked at.

* `scripts/coverage.R` generates the source file, one `box::use(package_name/<module>)` per `src/package_name/*.r`
  except `__init__.r` (the same set `scripts/gen-rd.R` documents), and a test file that calls
  `testthat::test_dir()` on `src/package_name/__tests__`. It prints the coverage and, given a path, writes a
  Cobertura XML report with `covr::to_cobertura()`.
* `just coverage` runs it with uvr, or rig with `R_TOOL=rig`.
* covr is a dev dependency in `uvr.toml` and `rproj.toml`.
* CI runs it after the tests and uploads `cobertura.xml` with `codecov/codecov-action`, using the
  `CODECOV_TOKEN` repository secret.

## Consequences

* Good, because a new module is covered without changes to the script.
* Good, because coverage uses the same testthat suite and helper files as `just test`.
* Bad, because the tests run twice in CI: once in `scripts/run-tests.R`, once under covr.
* Bad, because a project made from the template needs a Codecov account and a `CODECOV_TOKEN` secret, or must
  delete the upload step. Without the token the upload fails, but the step doesn't fail CI.
* Risk: covr's box support is recent. A change in box's internals (covr reads a module object's `spec` and
  `namespace` attributes) could break it.
* Note: modules nested in subdirectories of `src/package_name` are not picked up; add them to the generated
  source file if a project needs them.

## Confirmation

`just coverage` reports 100% for `hello.r`, and CI uploads the report to Codecov.

## Links

| Type | Links |
| -----| ------|
| **ADRs**   | [ADR-005](005-generate-api-reference-with-box-and-rd2qmd.md) (same module set as the API reference) |
| **Docs**   | [covr](https://covr.r-lib.org/), [covr box support (r-lib/covr#491)](https://github.com/r-lib/covr/issues/491), [codecov-action](https://github.com/codecov/codecov-action) |
| **Issues** | |
| **PRs**    | |
