<!--
SPDX-FileCopyrightText: 2024 RepRep's DMP Template Authors <https://github.com/reproducible-reporting/dmp-template/blob/main/AUTHORS.md>
SPDX-License-Identifier: CC-BY-NC-SA-4.0
-->

# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

(no changes yet)

## [4.0rc1] - 2026-12-23

The template and the DMPs that use it are now maintained together in this repository.
See [`README.md`](README.md) for instructions.

### Added

- The DMPs of the eMLP-MD and Lubricants-RB projects,
  which were previously maintained in separate repositories.
  Each DMP is a single YAML file in `projects/`.
- `projects/template.yaml`, with placeholders for all fields.
  Copy this file to create a new DMP.
- `plan.py`, a single StepUp workflow that builds the PDFs of all DMPs in `output/`.
  It does not need a network connection.
- `setup.sh`, which installs a pinned software environment in `.venv`, including Typst.
  It supports Linux on `x86_64` and macOS on Apple Silicon.
  The `uv.lock` file is now tracked with Git.
- A GitHub Actions workflow that builds all PDFs on Linux and macOS,
  for every pull request, every push to `main` and every release tag.
  The PDFs can be downloaded from the "Actions" tab on GitHub.
  For release tags, it also creates a GitHub release with the PDFs of the DMPs.
  Release candidates, e.g. `v4.0rc1`, become pre-releases.
- A GitHub Actions workflow that runs all pre-commit hooks,
  for every pull request and every push to `main`.

### Changed

- The template and the DMPs in this repository share one version and date,
  which are taken from the last commit.
  The preamble of the PDFs no longer mentions separate versions and dates
  for the template and the DMP.
- The source link in the preamble points to this repository, for all DMPs.
- The rules for version numbers cover the template and all DMPs together.
- Switch to StepUp 4.3, and replace StepUp RepRep with StepUp Report.
- Switch from pre-commit to [prek](https://prek.j178.dev/) for running the pre-commit hooks.
  The hooks are still configured in `.pre-commit-config.yaml`.
- All authors, including those of the DMPs, are listed in `AUTHORS.md`.
  The copyright lines in individual files refer to this list and no longer name individual authors.

### Removed

- Support for Cookiecutter. Version 3.0.2 is the last release that supports it.
  Existing DMPs created with v3 or earlier keep working,
  because they download a tagged version of the template.
- The fields `github_owner` and `github_repository`, and the file `dmp/template.yaml`.
- `test.sh`, which tested the Cookiecutter template.

## [3.0.2] - 2026-11-25

This release only fixes the infrastructure for new DMPs.
The template (`dmp_template.typ`) and the fields in `fields.yaml` are unchanged since v3.0.1.

### Fixed

- `generate.py` imports `datetime` as `dt`.
  The ruff version in the pre-commit configuration of v3.0.1 requires this alias,
  so the `ruff-check` hook failed in DMPs created from or updated to v3.0.1.
- `test.sh` runs all pre-commit hooks on all files,
  so such failures are detected before a release.

## [3.0.1] - 2026-11-25

This release only changes the infrastructure for new DMPs.
The template (`dmp_template.typ`) and the fields in `fields.yaml` are unchanged since v3.0.

### Added

- Instructions in `README.md` for updating an existing DMP with Cookiecutter.

### Changed

- Use [uv](https://docs.astral.sh/uv/) instead of pip to create the software environment:
  `setup-venv-uv.sh` replaces `setup-venv-pip.sh`
  and `pyproject.toml` replaces `requirements.txt`.
  The script installs uv and the latest Python release in `.venv`,
  so Python no longer needs to be installed beforehand.
  The `uv.lock` file is not tracked with Git.
- Update to StepUp 4.2.0 and StepUp RepRep 4.2.0.
- `plan.py` downloads `dmp_template.typ` with curl instead of wget,
  so wget is no longer needed.
  The download is rechecked at every build.
- The `generate.py` script is also rechecked at every build.
- The template dates (current and latest) are the dates of the last commits
  that modified `dmp_template.typ`,
  and the fields date is the date of the last commit that modified `fields.yaml`.
  Changes to the infrastructure no longer affect these dates.
- Remove the redundant `©` character from the SPDX headers.
- Version numbers may have a third (patch) component,
  for changes that do not affect the template or the fields.

### Fixed

- `dmp/template.yaml` refers to the current template version.
  In v2.1 and v3.0, it still referred to v2.0,
  so DMPs created from these releases use the v2.0 template,
  unless `version` was changed manually.

## [3.0] - 2026-09-02

### Changed

- Update to StepUp 4 and Typst 0.15.1.
- Add `ruff.toml` configuration.

## [2.1] - 2026-03-30

### Added

- `AUTHORS.md` file for copyright purposes

### Changed

- Update to StepUp 3.
- Refer to BtrUp for backups.
- Use REUSE.software for licensing information.
- Replace "mounting" of remote datasets with "synchronization", as this is more efficient and robust.
- Include workflows in the dataset category.
- Minor refinements to the template.

### Fixed

- Fixed minor mistake (current template date) in the template.

## [2.0] - 2025-02-13

### Changed

- Switched to Typst for PDF build.
- Automatically fill in date when the DMP is built.
- Moved template-related fields from `fields.yaml` to `template.yaml` to facilitate testing.
- New or changed fields in `template.yaml`:
  - Added `owner` for the GitHub account hosting the DMP.
  - Replaced `principal_investigators` and `other_researchers`
    with `persons` in `template.yaml`.
- Minor revisions to the template.

## [1.1] - 2024-05-24

### Changed

- Moved a few details out, and reference the relevant parts of the StepUp RepRep documentation.

## [1.0] - 2024-05-20

### Added

- Initial version, adapted from the generic DMP+ from [DMP Online](https://dmponline.be).
- A generic template for a data management plan, of which specific versions can be made
  by filling in the relevant fields with Jinja.

[1.0]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v1.0
[1.1]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v1.1
[2.0]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v2.0
[2.1]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v2.1
[3.0]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v3.0
[3.0.1]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v3.0.1
[3.0.2]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v3.0.2
[4.0rc1]: https://github.com/reproducible-reporting/dmp-template/releases/tag/v4.0rc1
[unreleased]: https://github.com/reproducible-reporting/dmp-template
