## [0.8.0](https://github.com/novica/r-project-template/compare/package_name-v0.7.0...package_name-v0.8.0) (2026-12-14)


### Features

* measure test coverage with covr ([#53](https://github.com/novica/r-project-template/issues/53)) ([8640d05](https://github.com/novica/r-project-template/commit/8640d056dbb3cb6b299bd33031deb194f397bee7))


### Documentation

* drop ry from README limitations ([#51](https://github.com/novica/r-project-template/issues/51)) ([22d6e06](https://github.com/novica/r-project-template/commit/22d6e067f0e95a462b0376cf7021142dcde729a1))
* refresh README for coverage setup ([#54](https://github.com/novica/r-project-template/issues/54)) ([7ac743e](https://github.com/novica/r-project-template/commit/7ac743e2bfb1d8191ef1ee7c47163b68fd518573))
* update ry box limitations for ry 0.16.0 ([#49](https://github.com/novica/r-project-template/issues/49)) ([60569e9](https://github.com/novica/r-project-template/commit/60569e9c465449c192db481cd974127b02f32e72))

## [0.7.0](https://github.com/novica/r-project-template/compare/package_name-v0.6.1...package_name-v0.7.0) (2026-12-12)


### Features

* support rig proj alongside uvr ([#45](https://github.com/novica/r-project-template/issues/45)) ([34f31e3](https://github.com/novica/r-project-template/commit/34f31e36bb0cc0fd191d266087452604588465ca))


### Documentation

* update ry box limitations for ry 0.15.1 ([#47](https://github.com/novica/r-project-template/issues/47)) ([ee612b6](https://github.com/novica/r-project-template/commit/ee612b656584862e32669474514c7b6759116ac7))

## [0.6.1](https://github.com/novica/r-project-template/compare/package_name-v0.6.0...package_name-v0.6.1) (2026-09-24)


### Documentation

* correct ry box limitations and fill README gaps ([#41](https://github.com/novica/r-project-template/issues/41)) ([df4f9ad](https://github.com/novica/r-project-template/commit/df4f9ad094f50f7bc08c3da48d1fb4ed8fd7fe6f))

## [0.6.0](https://github.com/novica/r-project-template/compare/package_name-v0.5.1...package_name-v0.6.0) (2026-09-24)


### Features

* add ry static checker and track latest tool versions ([#39](https://github.com/novica/r-project-template/issues/39)) ([ef3c105](https://github.com/novica/r-project-template/commit/ef3c1057c7e8aa5072020e8a7167415a4d0f3a77))

## [0.5.1](https://github.com/novica/r-project-template/compare/package_name-v0.5.0...package_name-v0.5.1) (2026-09-04)


### Bug Fixes

* lockfile was stale causing failing CI ([#37](https://github.com/novica/r-project-template/issues/37)) ([2cdd971](https://github.com/novica/r-project-template/commit/2cdd97183c588de8c6ab125d03ea27184068a65b))

## [0.5.0](https://github.com/novica/r-project-template/compare/package_name-v0.4.0...package_name-v0.5.0) (2026-07-11)


### Features

* migrate R dependency management from rv to uvr ([#31](https://github.com/novica/r-project-template/issues/31)) ([f225ac1](https://github.com/novica/r-project-template/commit/f225ac1811a0402c65af581db62fb7aab0230b64))
* replace quartify with box's own doc parser + rd2qmd ([#29](https://github.com/novica/r-project-template/issues/29)) ([a066e1c](https://github.com/novica/r-project-template/commit/a066e1cd8a977d959356f8d4d3df325714c81409))
* show package version in docs site footer ([#35](https://github.com/novica/r-project-template/issues/35)) ([eea63a9](https://github.com/novica/r-project-template/commit/eea63a998c78dac29aee64215fa3b9424772788d))


### Bug Fixes

* use rd2qmd's convert subcommand (0.4.0 CLI break) ([#33](https://github.com/novica/r-project-template/issues/33)) ([b6a8fbe](https://github.com/novica/r-project-template/commit/b6a8fbed53c1381c86f2673513eb2d9251cbb2ba))
* use uvr run instead of bare Rscript in CI/justfile ([#32](https://github.com/novica/r-project-template/issues/32)) ([1827584](https://github.com/novica/r-project-template/commit/182758497289c466f5ec954d47af14d34e570ef3))

## [0.4.0](https://github.com/novica/r-project-template/compare/package_name-v0.3.0...package_name-v0.4.0) (2026-07-04)


### Features

* Docs/unify quarto website ([#26](https://github.com/novica/r-project-template/issues/26)) ([dfb7ee7](https://github.com/novica/r-project-template/commit/dfb7ee77d0770cdc7f459a6ceab11c9e252c93d7))

## [0.3.0](https://github.com/novica/r-project-template/compare/package_name-v0.2.0...package_name-v0.3.0) (2026-03-04)


### Features

* add jarl pre-commit ([#14](https://github.com/novica/r-project-template/issues/14)) ([01032af](https://github.com/novica/r-project-template/commit/01032afca3b9ea54664dbbc7ebf3e7ce63a640aa))

## [0.2.0](https://github.com/novica/r-project-template/compare/package_name-v0.1.3...package_name-v0.2.0) (2026-02-28)


### Features

* just and uv to dockerfile ([#11](https://github.com/novica/r-project-template/issues/11)) ([8742701](https://github.com/novica/r-project-template/commit/87427014823a877e9b59e77ce3c77a1a1aab00f4))

## [0.1.3](https://github.com/novica/r-project-template/compare/package_name-v0.1.2...package_name-v0.1.3) (2026-02-28)


### Bug Fixes

* add quarto step to workflow ([be1fa0b](https://github.com/novica/r-project-template/commit/be1fa0be5e42b7e95618b4fe42aa5e3616b5bd41))
* add quarto step to workflow ([3ec89fb](https://github.com/novica/r-project-template/commit/3ec89fbc67f6aa09cb5c0722be71f30da64d93dc))

## [0.1.2](https://github.com/novica/r-project-template/compare/package_name-v0.1.1...package_name-v0.1.2) (2026-02-24)


### Bug Fixes

* steps in workflow ([5bfc91c](https://github.com/novica/r-project-template/commit/5bfc91cef49a653f17b643e3f6e7203e6e4c475b))
* typos in reame ([659ce6e](https://github.com/novica/r-project-template/commit/659ce6eb44318192b30fb19f47415cf2a1d1547a))

## [0.1.1](https://github.com/novica/r-project-template/compare/package_name-v0.1.0...package_name-v0.1.1) (2026-02-24)


### Bug Fixes

* gh-pages to deploy from one workflow ([ccc4691](https://github.com/novica/r-project-template/commit/ccc46917e4ade396b1a3d59d093cb7aeed1c25b8))

## Changelog

All notable changes to this project will be documented in this file.

## [0.1.0] - 2026-02-19
- Initial project template with demo, tests, CI, and docs workflow.
