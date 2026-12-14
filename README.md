# R project template

<!-- badges: start -->
[![CI](https://github.com/novica/r-project-template/actions/workflows/ci.yml/badge.svg)](https://github.com/novica/r-project-template/actions/workflows/ci.yml)
[![release](https://github.com/novica/r-project-template/actions/workflows/release-please.yml/badge.svg)](https://github.com/novica/r-project-template/actions/workflows/release-please.yml)
[![docs](https://github.com/novica/r-project-template/actions/workflows/generate-docs.yml/badge.svg)](https://github.com/novica/r-project-template/actions/workflows/generate-docs.yml)
[![codecov](https://codecov.io/gh/novica/r-project-template/graph/badge.svg)](https://codecov.io/gh/novica/r-project-template)
[![Dependabot](https://img.shields.io/github/issues-search?query=repo%3Anovica%2Fr-project-template%20is%3Apr%20author%3Aapp%2Fdependabot%20is%3Aopen&label=Dependabot%20PRs)](https://github.com/novica/r-project-template/issues?q=is%3Apr%20is%3Aopen%20author%3Aapp%2Fdependabot)
[![air](https://img.shields.io/badge/-air-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/posit-dev/air/)
[![box](https://img.shields.io/badge/-box-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/klmr/box)
[![jarl](https://img.shields.io/badge/-jarl-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/etiennebacher/jarl/)
[![uvr](https://img.shields.io/badge/-uvr-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/nbafrank/uvr)
[![rd2qmd](https://img.shields.io/badge/-rd2qmd-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/eitsupi/rd2qmd)
[![ry](https://img.shields.io/badge/-ry-000000?logo=r&logoColor=white&labelColor=276DC3)](https://github.com/sims1253/ry)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)
[![License](https://img.shields.io/badge/License-BSD%203--Clause-blue.svg)](https://opensource.org/licenses/BSD-3-Clause)
<!-- badges: end -->

This is an attempt to make an R project template, that is not an R package, and that uses some of the recent tools that have been created in the R ecosystem. The template is inspired by the [python-project-template](https://github.com/gemmadanks/python-project-template/) by Gemma Danks.

The project features uvr for project/package management and R version installation (with [rig proj](https://rig.r-lib.org/reference/proj.html) as a drop-in alternative), jarl for linting, air for formatting, ry for static type checking, justfile, testthat testing with covr coverage, a Quarto documentation site, .editorconfig, .devcontainer, GitHub Actions CI, and automated semantic releases.

While the template can help you start writing code immediately without having to spend time deciding what tools or conventions to use, the tools and conventions that it introduces are not the *default*
way of doing things in the R world, and there is a question mark if they get adopted in the future or not.

## How to use this template

1. 🌱 Create a New Repository on GitHub
    1. Click **["Use this template"](https://github.com/novica/r-project-template/generate)**.
    1. Choose “Create a new repository”.
    1. Pick a name for your new project (for example, `my-awesome-package`).
    1. Clone your new repo locally
1. 🏡 Customise the repository
    1. Rename your package directory `cd src; mv package_name my_package`
    1. Update [uvr.toml](https://github.com/novica/r-project-template/blob/main/uvr.toml) with your package name, author, and description, and preferred repository.
    1. Update the package name in [rproj.toml](https://github.com/novica/r-project-template/blob/main/rproj.toml) too, or, if you will only use one tool, delete the other tool's files (see [Using rig instead of uvr](#using-rig-instead-of-uvr)).
    1. Update all references to package_name in:
        - [scripts/](https://github.com/novica/r-project-template/tree/main/scripts) (`run-tests.R`, `gen-rd.R`, `coverage.R`)
        - [docs/](https://github.com/novica/r-project-template/tree/main/docs) (`_quarto.yml`)
        - [notebooks/demo.qmd](https://github.com/novica/r-project-template/blob/main/notebooks/demo.qmd)
        - [release-please-config.json](https://github.com/novica/r-project-template/blob/main/release-please-config.json)
        - [docs GitHub Actions workflow](https://github.com/novica/r-project-template/blob/main/.github/workflows/generate-docs.yml)
        - This README (including badge links)
    1. Update the `"package-name"` field in [release-please-config.json](https://github.com/novica/r-project-template/blob/main/release-please-config.json) with your package name for automatically bumping the version number in [uvr.toml](https://github.com/novica/r-project-template/blob/main/uvr.toml) (see [release-please issue #2561](https://github.com/googleapis/release-please/issues/2561)).
    1. Customise this README with a description of your project and planned features.
    1. Clear the `NEWS.md`.
    1. Enable automated releases by permitting GitHub Actions to open PRs (Settings -> Actions -> Workflow permissions) and add an initial commit hash to bootstrap the release-please in [.release-please-manifest.json](https://github.com/novica/r-project-template/blob/main/.release-please-manifest.json).
    1. Enable publishing to GitHub Pages (Settings -> Pages).
    1. Set up [Codecov](https://about.codecov.io/) for the repository and add its upload token as the `CODECOV_TOKEN` repository secret (Settings -> Secrets and variables -> Actions), or delete the "Upload coverage to Codecov" step from [ci.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/ci.yml) and the codecov badge.

## 🚀 Features

- Modular project directory structure using [box](https://klmr.me/box/articles/box.html).
- README template with badges.
- Packaging, dependency management, and R version installation via [uvr](https://github.com/nbafrank/uvr): [uvr.toml](https://github.com/novica/r-project-template/blob/main/uvr.toml), or via [rig proj](https://rig.r-lib.org/reference/proj.html): [rproj.toml](https://github.com/novica/r-project-template/blob/main/rproj.toml).
- Linting via [Jarl](https://jarl.etiennebacher.com/).
- Formatting via [Air](https://posit-dev.github.io/air/).
- Static type and scope checking via [ry](https://github.com/sims1253/ry).
- Testing framework using [testthat](https://testthat.r-lib.org/).
- Test coverage of the box modules via [covr](https://covr.r-lib.org/), uploaded to [Codecov](https://about.codecov.io/) from CI: [scripts/coverage.R](https://github.com/novica/r-project-template/blob/main/scripts/coverage.R).
- [Git hooks](https://github.com/novica/r-project-template/blob/main/.pre-commit-config.yaml) via [prek](https://prek.j178.dev/) (formatting, linting and static checking).
- Editor setup for VS Code / Positron: recommended extensions for air, jarl, ry and Quarto ([.vscode/extensions.json](https://github.com/novica/r-project-template/blob/main/.vscode/extensions.json)), format on save ([.vscode/settings.json](https://github.com/novica/r-project-template/blob/main/.vscode/settings.json)).
- CI using [GitHub Actions](https://docs.github.com/en/actions): [.github/workflows/ci.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/ci.yml).
- Docs generated with [box](https://klmr.me/box/)'s own roxygen parser + [rd2qmd](https://github.com/eitsupi/rd2qmd) and rendered as a single [Quarto](https://quarto.org/) website, deployed to GitHub Pages via GitHub action: [.github/workflows/generate-docs.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/generate-docs.yml).
- Templates for GitHub issues: bug report ([01-bug.yml](https://github.com/novica/r-project-template/blob/main/.github/ISSUE_TEMPLATE/01-bug.yml)) and feature request ([02-feature.yml](https://github.com/novica/r-project-template/blob/main/.github/ISSUE_TEMPLATE/02-feature.yml)).
- Template for GitHub pull request: [.github/pull_request_template.md](https://github.com/novica/r-project-template/blob/main/.github/pull_request_template.md).
- Template for [documenting architectural decisions](https://adr.github.io/): [docs/architecture/adr/template.md](https://github.com/novica/r-project-template/blob/main/docs/architecture/adr/template.md).
  - ADR to explain the rationale for using ADRs: [docs/architecture/adr/001-use-architectural-decision-records.md](https://github.com/novica/r-project-template/blob/main/docs/architecture/adr/001-use-architectural-decision-records.md).
- [Dependabot](https://docs.github.com/en/code-security/dependabot) weekly updates for GitHub Actions: [.github/dependabot.yml](https://github.com/novica/r-project-template/blob/main/.github/dependabot.yml).
- Release automation via GitHub action from [release-please](https://github.com/googleapis/release-please): [release-please-config.json](https://github.com/novica/r-project-template/blob/main/release-please-config.json).
- PR title check so every squash commit is a valid Conventional Commit for release-please: [.github/workflows/pr-title.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/pr-title.yml).
- Citation metadata, automatically updated for each new release: [CITATION.cff](https://github.com/novica/r-project-template/blob/main/CITATION.cff).
- [EditorConfig](https://editorconfig.org/) configuration for consistent coding style across editors: [.editorconfig](https://github.com/novica/r-project-template/blob/main/.editorconfig).

## ‼️ Limitations

- `pkgdown` cannot be used for documentation because it expects an R package with a `DESCRIPTION` file, which this template does not have.
- `devtools::check()` does not work because it expects a package structure with a `DESCRIPTION` file and an `R/` directory for source code, which this template does not have.

## 📦 Installation

### Working in a development container

A [Dockerfile](https://github.com/novica/r-project-template/blob/main/.devcontainer/Dockerfile) and [configuration](https://github.com/novica/r-project-template/blob/main/.devcontainer/devcontainer.json) in [.devcontainer](https://github.com/novica/r-project-template/tree/main/.devcontainer) can be used in VSCode or GitHub Codespaces to work in a pre-configured development environment. It uses a minimal Debian base image and installs Quarto, uvr (which then installs R itself), air, jarl, ry, prek, rd2qmd, and just.

To open the project in the container VSCode, you will need to add the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) and download [Docker](https://docs.docker.com/get-started/get-docker/) (or [Podman](https://podman.io/docs/installation) -- and [configure VSCode to use podman instead of Docker](https://code.visualstudio.com/remote/advancedcontainers/docker-options#_podman)) -- see the [VSCode tutorial on devcontainers](https://code.visualstudio.com/docs/devcontainers/tutorial) for more details on using devcontainers. Then run:

``` bash
Dev Containers: Reopen in Container
```

### Manual installation

1. [Install uvr](https://github.com/nbafrank/uvr)
1. [Install air](https://posit-dev.github.io/air/cli.html), [jarl](https://jarl.etiennebacher.com/) and [ry](https://github.com/sims1253/ry#install) (the git hooks run the installed binaries)
1. optional, if you want to use shortcut commands, [install just](https://just.systems/)
1. optional, if you want to use pre-commit hooks, [install prek](https://prek.j178.dev/)
1. optional, if you want to build the docs site locally, [install Quarto](https://quarto.org/docs/get-started/) and [rd2qmd](https://github.com/eitsupi/rd2qmd)
1. Clone and install the project using uvr:

```bash
git clone https://github.com/novica/r-project-template
cd r-project-template
uvr r install $(cat .r-version)
uvr sync
```

1. Install pre-commit hooks (only needs to be done once): `just pre-commit-install`

### Day-to-day: is `uvr` how you run things?

No — `uvr` only installs R itself and syncs `.uvr/library`; `.Rprofile` then wires that library onto
`.libPaths()` automatically. Once you've run `uvr sync`, write and run code in `src/package_name/` and
`notebooks/` from your normal R session (RStudio/Positron/terminal R, or `quarto render`) — no `uvr` prefix
needed. Reach for `uvr` again only when dependencies change (`uvr sync`/`uvr update`) or for headless script
execution (`uvr run <script>.R`, used by `just test`/CI, since it also finds the right R binary).

### Using rig instead of uvr

The template also carries a [rig proj](https://rig.r-lib.org/reference/proj.html) setup: `rproj.toml` and
`rproj.lock` list the same packages as `uvr.toml` and `uvr.lock` (see
[ADR-008](https://github.com/novica/r-project-template/blob/main/docs/architecture/adr/008-support-rig-proj-alongside-uvr.md)). uvr stays the default, and CI and the
devcontainer use it.

1. [Install rig](https://github.com/r-lib/rig). Some distros package it as `r-rig`; the
   `justfile` finds either name. rig defaults to admin mode, which installs R system-wide with sudo; to
   install R into your home directory instead, run `rig config set mode user` once, or set `RIG_MODE=user`.
1. Set `R_TOOL=rig` (e.g. in your shell profile) so the `just` recipes use rig, then run `just install`
   (`rig proj sync`). This installs the R version `rproj.toml` pins and the packages into `.rvenv/lib`.
1. `rig proj sync` also writes `.Renviron` and `.rvenvlib/` (both gitignored). From then on, plain R sessions
   started in the project root use `.rvenv/lib` instead of `.uvr/library`. To go back to uvr, delete them.
1. Add packages with `just add <pkg>` or `just add-dev <pkg>`, which update both tools' manifests and lockfiles.
   With rig installed, a prek hook checks that `rproj.lock` is up to date.

To run your own project's CI with rig, replace the uvr steps in
[ci.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/ci.yml) (and the R setup in
[generate-docs.yml](https://github.com/novica/r-project-template/blob/main/.github/workflows/generate-docs.yml))
with:

```yaml
      - name: Install rig
        run: curl -fsSL https://github.com/r-lib/rig/releases/download/latest/rig-linux-x86_64-latest.tar.gz | sudo tar xz -C /usr/local

      - name: Install R and sync project (fails if rproj.lock is out of date)
        run: rig proj sync --locked

      # ... format, lint and type check steps unchanged ...

      - name: Run tests with testthat
        run: rig run scripts/run-tests.R

      - name: Measure test coverage
        run: rig run scripts/coverage.R -- cobertura.xml

      # ... Codecov upload step unchanged ...
```

If you settle on one tool, delete the other's files: `uvr.toml`, `uvr.lock`, `.r-version` and the `.Rprofile`
block for uvr; `rproj.toml`, `rproj.lock` and the rig block in `.gitignore` for rig. Then drop the `R_TOOL`
switch and the other tool's commands from the `justfile`, `.pre-commit-config.yaml` and
`release-please-config.json`.

## 🧪 Common Tasks

Several common tasks have been added as recipes to a [justfile](https://github.com/novica/r-project-template/blob/main/justfile) in the root of the repository:

```bash
    default             # Default recipe (shown when running plain `just`)
    install             # Install R and dependencies (uvr sync, or rig proj sync with R_TOOL=rig)
    update              # Upgrade packages to the latest versions available (uvr update, or rig with R_TOOL=rig)
    add <pkgs>          # Add runtime dependencies to both uvr.toml and rproj.toml
    add-dev <pkgs>      # Add dev-only dependencies to both uvr.toml and rproj.toml
    lint                # Lint (Jarl check)
    format              # Format (Air format)
    typecheck           # Static type/scope check (ry)
    test                # Run testthat
    coverage            # Measure test coverage (covr)
    docs-build          # Build docs (box + rd2qmd generate reference md, Quarto renders the site)
    pre-commit-install  # Install git hooks (via prek)
    pre-commit          # Run all git hooks (via prek)
```

## 📚 Documentation

- Generated with box's own roxygen parser + [rd2qmd](https://github.com/eitsupi/rd2qmd) and rendered as a single [Quarto](https://quarto.org/) website (`just docs-build`), combining this README, the architecture/ADR docs, and the generated API reference. See [ADR-004](https://github.com/novica/r-project-template/blob/main/docs/architecture/adr/004-unify-docs-into-single-quarto-website.md).

## 🔄 Releases

Managed by release-please: [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/) drive [semantic versioning](https://semver.org/) and an autogenerated `NEWS.md`.

- Configuration: [release-please-config.json](https://github.com/novica/r-project-template/blob/main/release-please-config.json)
- Version source: [uvr.toml](https://github.com/novica/r-project-template/blob/main/uvr.toml) and [rproj.toml](https://github.com/novica/r-project-template/blob/main/rproj.toml)

## 📂 Project Structure

```bash
.
├── src/
│   └── package_name/              # Source package
│       ├── __init__.r
│       ├── hello.r                # Example module (replace with real code)
│       └── __tests__/             # Test suite for the example module
│           ├── __init__.r
│           ├── helper-module.r
│           └── test-hello.r
├── scripts/                       # Helper scripts run via `uvr run` (tests, coverage, API reference generation)
├── data-raw/                       # Raw data used in the project (if applicable)
├── docs/                           # Documentation site (Quarto website, see ADR-004)
│   ├── _quarto.yml                # Hand-authored Quarto website project
│   ├── index.qmd                  # Home page ({{< include _readme.md >}})
│   ├── architecture/               # Hand-written: architecture overview + ADRs
│   │   ├── index.md
│   │   └── adr/
│   ├── reference/                  # Generated by rd2qmd (gitignored, rebuilt by `just docs-build`)
│   └── html/                      # Rendered site output (gitignored; deployed to GitHub Pages)
├── notebooks/                     # Quarto notebooks
│   └── demo.qmd
├── .github/
│   ├── workflows/
│   │   ├── ci.yml                # Format, lint, type check, test, coverage
│   │   ├── generate-docs.yml     # Generate and deploy docs
│   │   ├── pr-title.yml          # Conventional Commit PR titles
│   │   ├── release-please.yml    # Automated releases
│   │   └── update-citaton-date-released.yml     # Update date-released in CITATION.cff on new release
│   ├── ISSUE_TEMPLATE/            # Bug report and feature request templates
│   ├── pull_request_template.md
│   └── dependabot.yml             # Weekly GitHub Actions updates
├── .devcontainer/                 # Dev container configuration
│   ├── devcontainer.json
│   └── Dockerfile
├── .vscode/                       # Recommended extensions and editor settings
├── uvr.toml                       # Project metadata + dependencies (uvr)
├── uvr.lock                       # Locked dependency versions (uvr)
├── .r-version                     # Pinned exact R version (uvr)
├── .Rprofile                      # Adds .uvr/library to .libPaths() in interactive sessions (uvr)
├── rproj.toml                     # Project metadata + dependencies (rig proj alternative)
├── rproj.lock                     # Locked dependency versions for all platforms (rig proj)
├── air.toml                       # Formatter configuration (air)
├── jarl.toml                      # Linter configuration (jarl)
├── ry.toml                        # Static checker configuration (ry)
├── README.md                      # Project overview (you are here)
├── CITATION.cff                   # Citation metadata
├── CONTRIBUTING.md                # Contribution guidelines
├── CODE_OF_CONDUCT.md             # Code of conduct
├── CLAUDE.md                      # Guidance for AI coding assistants
├── LICENSE                        # License
├── NEWS.md                        # Generated by release-please (post-release)
├── .pre-commit-config.yaml         # Git hooks configuration (run via prek)
├── .release-please-manifest.json  # Release-please state
├── release-please-config.json     # Release-please configuration
├── justfile                       # justfile containing recipes for common tasks
├── .editorconfig                  # Ensures consistent code style across editors
└── .gitignore
```

Note that while it is common practice to keep the config files at the root of the
repository, and this is what I recommend, it is possible to customise the
location of some of them if you prefer
(e.g. the path to `release-please-config.json` [can be specified in the
release-please.yml file for the GitHub action]
(<https://github.com/googleapis/release-please-action?tab=readme-ov-file#advanced-release-configuration>).

## 🤝 Contributing

Use [conventional commit](https://www.conventionalcommits.org/) messages (feat:, fix:, docs:, etc.). Ensure:

- Lint, format & ry check clean
- Tests pass
- Docs build without warnings
- ADR drafted for architecturally significant changes

Suggestions and improvements to this template are very welcome — feel free to open an issue or pull request if you spot something that could be refined, added or removed.

## 📖 Citation

If used in research, cite via [CITATION.cff](https://github.com/novica/r-project-template/blob/main/CITATION.cff).

## 🛡 License

BSD-3-Clause – see [LICENSE](https://github.com/novica/r-project-template/blob/main/LICENSE).

Happy coding! 🚀
