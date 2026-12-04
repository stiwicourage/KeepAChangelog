# Changelog

All notable changes to this project will be documented in this file and **PREVIEW / UNRELEASED** changes will be included in the next **stable** release!

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [1.0.0] - 2026-12-04

### Added

- Documented in `README.md` how maintainers withdraw a faulty release: unlist the version on the PowerShell Gallery, mark the GitHub release and the `CHANGELOG.md` and `RELEASE_NOTE.md` headings as `[YANKED]`, and ship the fix as a new version.

### Changed

- Documented that prereleases are published only when a maintainer runs the `Publish Module` workflow manually on `develop`, and that Dependabot `powershell-ci` version bumps do not get changelog or release-note entries.
- `run.ps1` is now tracked, so a fresh clone has the full local quality loop that `README.md` and `CONTRIBUTING.md` describe.
- `run.ps1` now runs the Pester unit tests and the coverage check with `Invoke-NovaTest` before `Test-NovaBuild`, so the local quality loop runs the same tests as CI.
- `README.md` now loads the Keep a Changelog logo from `docs/assets/images/keep-a-changelog-logo.svg` in this repository instead of an external CloudFront URL, and its tagline no longer carries a "™" mark that the Keep a Changelog 1.1.0 site does not use.

### Removed

- Removed the unused screenshots under `docs/_review/` from the GitHub Pages source.
- Removed `docs/schema/`, a copy of the NovaModuleTools `project.json` schema that the build wrote into the GitHub Pages source, and ignored the folder so builds do not add it again.

### Fixed

- Fixed `SECURITY.md` so it names KeepAChangelog instead of NovaModuleTools.
- Fixed `CONTRIBUTING.md` so it no longer references text-formatting scripts and tests that do not exist, states that `PSAvoidUsingWriteHost` is the only excluded PSScriptAnalyzer rule, and names PowerShell 7.4 as the compatibility target.
- Renamed `.github/prompts/markdown.promt.md` to `markdown.prompt.md`.
- Fixed the build and test commands in `README.md` and `CONTRIBUTING.md`: `Invoke-NovaTest` (`nova test`) runs the unit tests, `Test-NovaBuild` (`nova test --build`) runs only build-validation integration tests, and the nonexistent `Test-NovaBuild -Build` parameter is no longer documented.
- `README.md` release and rollback examples no longer name a specific version, so they stay correct after each release.
- `Test-KeepAChangelogFile` now reports an empty or whitespace-only changelog as invalid with one clear error that suggests `Initialize-KeepAChangelogFile`, and `Move-UnreleasedChangelog` stops with the same message, instead of both writing several parameter-binding errors that name internal functions. The `Test-KeepAChangelogFile` help documents the message.

## [0.4.1] - 2026-11-22

### Fixed

- Corrected the `0.2.2`, `0.2.3`, and `0.2.4` sections in `CHANGELOG.md` and `RELEASE_NOTE.md` so each fix is listed only under the release that shipped it, and added the missing `0.2.3` entry about the renamed internal helpers.
- Fixed the `0.1.1` footer link in `CHANGELOG.md` and `RELEASE_NOTE.md` so it points to the `0.1.1` release tag instead of a compare link from an internal commit.

## [0.4.0] - 2026-11-22

### Changed

- Moved CI, release, and security scanning to the shared `stiwicourage/powershell-ci` reusable workflows, pinned to a released tag. `Tests.yml` and `Publish.yml` are now thin callers, and the former `powershell.yml`, `codeql.yml`, and `dependency-review.yml` are combined in `Security.yml`.
- `./scripts/build/Invoke-ScriptAnalyzerCI.ps1` now delegates to the shared `powershell-ci` analyzer with the CI settings, so local runs and CI analyze `src/`, `scripts/`, `tests/`, and `run.ps1` and fail on every severity, including `Information`. It needs a `powershell-ci` checkout next to the repository or `POWERSHELL_CI_PATH`, and its `-IncludeTests` switch was removed.
- Functions now declare their return types with `[OutputType()]`, and commands use named parameters, so the code passes every PSScriptAnalyzer rule except `PSAvoidUsingWriteHost`.
- Releases now promote `## [Unreleased]` in both `CHANGELOG.md` and `RELEASE_NOTE.md` with the version and date, and create a GitHub release from the released `RELEASE_NOTE.md` section.
- Dependabot now proposes grouped `powershell-ci` updates daily, without the default release cooldown.
- Added the missing `[0.3.0]` section to `RELEASE_NOTE.md`, which the 0.3.0 release did not promote.

### Removed

- Removed the repository-local CI scripts under `scripts/build/ci/`, the local composite actions under `.github/actions/`, their tests, and the Codecov upload; `powershell-ci` now owns that behavior.

### Fixed

- Fixed `Move-UnreleasedChangelog` and `Initialize-KeepAChangelogFile` writing an extra blank line at the end of the file; they now end the file with exactly one trailing newline.

## [0.3.0] - 2026-05-20

### Added

- Added repository-scoped Agentic Copilot workflow scaffolding for maintainers, including specialized agents, reusable prompts, instruction files, skills, a streamlined pull request template, updated contribution guidance, and an internal `RELEASE_NOTE.md` placeholder for future interface-facing release summaries.
- Added provider-aware footer-link support so changelog initialization, validation, and release updates can generate and preserve GitHub, GitLab, and Azure DevOps footer links.
  - `Initialize-KeepAChangelogFile` and `Move-UnreleasedChangelog` now accept `-RepositoryProvider` when the repository host alone is not enough to identify the provider.
  - Self-hosted GitLab repositories can use `-RepositoryProvider GitLab` to generate GitLab `/-/compare/` and `/-/tags/` links.
  - Azure DevOps repositories can use `-RepositoryProvider AzureDevOps`, `-RepositoryTargetReference`, and `-ReleaseReference` to generate `branchCompare` footer links with explicit target and release refs.

### Fixed

- Fixed the GitHub Actions CodeScene coverage flow so source-mirrored tests publish and gate against the JaCoCo `artifacts/coverage.xml` artifact instead of the retired Cobertura path.
- Improved `Test-KeepAChangelogFile` diagnostics so obvious but invalid `Unreleased` heading variants now report the found heading and the expected `## [Unreleased]` format instead of only reporting the section as missing.

## [0.2.5] - 2026-05-15

### Fixed

- Fixed footer parsing so `Test-KeepAChangelogFile` and `Move-UnreleasedChangelog` accept valid reference-link footers even when blank lines separate the links.

## [0.2.4] - 2026-05-07
### Fixed
- Fixed `Move-UnreleasedChangelog` so changelogs that intentionally omit footer reference links can still promote `Unreleased` notes without requiring `-RepositoryUrl`.


## [0.2.3] - 2026-05-07
### Changed
- Renamed internal initialization and release helpers to follow the repository naming conventions; public commands are unchanged.

### Fixed
- Fixed `Test-KeepAChangelogFile` so changelogs with valid `Unreleased` and dated release headings can stay valid even when they intentionally omit footer reference links.


## [0.2.2] - 2026-05-07
### Fixed
- Fixed `Test-KeepAChangelogFile` so yanked release headings like `## [2.2.0] - 2026-05-06 [YANKED]` are accepted as valid Keep a Changelog release sections.


## [0.2.1] - 2026-05-06
### Fixed
- Moved the internal `Convert-ChangelogReleaseNotesToTagMessage` helper functions into `src/private/release` so every `src/public` file now contains exactly one top-level function and CI no longer needs the temporary `Invoke-NovaBuild -OverrideWarning` workaround.


## [0.2.0] - 2026-05-05
### Added
- Added `Get-KeepAChangelogVersion` and included `KeepAChangelogVersion` in `Move-UnreleasedChangelog` output so CI logs and bug reports show which module version produced the result.


### Changed
- Reworked `README.md` into a maintainer guide that explains the repository layout, local quality flow, CI/CD workflows, ScriptAnalyzer usage, CodeScene usage, release automation, and documentation ownership for the upcoming `1.0.0` release line.
- Moved the `Initialize-KeepAChangelogFile` internal helper functions into `src/private/initialize` so the initialization workflow follows the same private-helper structure as the rest of the module.


### Fixed
- Refactored the internal changelog validation helper into smaller private functions so the validation workflow keeps the same behavior while reducing method size and complexity ahead of `1.0.0`.
- Fixed `Move-UnreleasedChangelog` so re-releasing the same version after moving its notes back into `Unreleased` reuses the real previous release reference instead of generating a self-compare link.
- Fixed `Move-UnreleasedChangelog` so a new release date cannot be earlier than the latest existing release date in `CHANGELOG.md`, while still allowing first releases and same-day releases.


## [0.1.2] - 2026-05-04
### Added
- Added a GitHub Pages user manual in `docs/` for people using the `KeepAChangelog` module, with the original keep-a-changelog style, and a changelog panel that shows the current project `CHANGELOG.md`. The site now uses a feature-overview section for the KeepAChangelog module, a dedicated installation and command guide for the public commands, a CI/CD guide in the effort section with example links to the repository workflows, and the version derived from `CHANGELOG.md` to point the index-page version link at the matching PowerShell Gallery package URL.


### Changed
- Changed the `README.md` badges so the changelog-format badge is stable and the version badge is pulled dynamically from PowerShell Gallery instead of hardcoding a released version.


## [0.1.1] - 2026-05-02
### Added
- Created command `Initialize-KeepAChangelogFile`, allowed without `-PreviousReleaseReference`, and documented `main` and `develop` as valid previous refs.
- Created command `Move-UnreleasedChangelog`, `-Version` is required release input, and `-Date` is optional with `yyyy-MM-dd` validation.

[Unreleased]: https://github.com/stiwicourage/KeepAChangelog/compare/1.0.0...HEAD
[1.0.0]: https://github.com/stiwicourage/KeepAChangelog/compare/0.4.1...1.0.0
[0.4.1]: https://github.com/stiwicourage/KeepAChangelog/compare/0.4.0...0.4.1
[0.4.0]: https://github.com/stiwicourage/KeepAChangelog/compare/0.3.0...0.4.0
[0.3.0]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.5...0.3.0
[0.2.5]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.4...0.2.5
[0.2.4]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.3...0.2.4
[0.2.3]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.2...0.2.3
[0.2.2]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.1...0.2.2
[0.2.1]: https://github.com/stiwicourage/KeepAChangelog/compare/0.2.0...0.2.1
[0.2.0]: https://github.com/stiwicourage/KeepAChangelog/compare/0.1.2...0.2.0
[0.1.2]: https://github.com/stiwicourage/KeepAChangelog/compare/0.1.1...0.1.2
[0.1.1]: https://github.com/stiwicourage/KeepAChangelog/releases/tag/0.1.1
