<!--
SPDX-FileCopyrightText: 2024 RepRep's DMP Template Authors <https://github.com/reproducible-reporting/dmp-template/blob/main/AUTHORS.md>
SPDX-License-Identifier: CC-BY-NC-SA-4.0
-->

# Data Management Plan for StepUp-based Projects

[![Creative Commons License](https://i.creativecommons.org/l/by-nc-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-nc-sa/4.0/)

This work is licensed under a
[Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)](http://creativecommons.org/licenses/by-nc-sa/4.0/).

This repository contains a data management plan (DMP) template and the DMPs using this template.
The template is for research projects
where all source data (scripts, reports, etc.) are version-controlled with Git.
The template emphasizes the use of [StepUp](https://reproducible-reporting.github.io/stepup-core/)
for publication repositories, but this is not a strict requirement.
You can also use StepUp for non-publication repositories,
e.g. to process datasets or to build computational workflows.

## Data management plans in this repository

Each DMP is a single YAML file in the [`projects/`](projects/) directory.
The text shared by all DMPs is in the template [`dmp_template.typ`](dmp_template.typ).

1. [`emlp-md.yaml`](projects/emlp-md.yaml):
   "Groundbreaking models for spectroscopy and charge transport in molecular dynamics simulations"
1. [`lubricants-rb.yaml`](projects/lubricants-rb.yaml):
   "Bridging Time and Length Scales: From Atomistic Simulations to Constitutive Models"

These are living documents: the latest Git commit has the most recent information.
All PDFs show the version and date of the last commit in this repository.

## Version history

The history of changes to this repository is listed in [CHANGELOG.md](CHANGELOG.md).
The template and all DMPs share one version number.
Version numbers are of the form `{MAJOR}.{MINOR}.{PATCH}`,
where `.{PATCH}` is omitted when it is zero:

- The major version number is increased when the available fields change
  (see [`projects/template.yaml`](projects/template.yaml)),
  or when the template works differently.
- The minor version number is increased when the content of the template or of any DMP changes.
- The patch version number is increased after changes that do not affect the content of the PDFs,
  e.g. updates to the software environment.

Versions are tagged commits in the Git history, e.g. `v3.0.2`.
Release candidates have a suffix `rc` followed by a number, e.g. `v4.0rc1`.
When a version tag is pushed, GitHub creates a
[release](https://github.com/reproducible-reporting/dmp-template/releases) with the PDFs of the DMPs.
Release candidates become pre-releases.
Author contributions can also be found in the Git history.

## Setting up the software environment

You only need [Git](https://git-scm.com/), [curl](https://curl.se/)
and one of the following systems:

- Linux on `x86_64`,
- macOS on Apple Silicon (`arm64`).

Clone the repository and run the setup script in its root:

```bash
git clone https://github.com/reproducible-reporting/dmp-template.git
cd dmp-template
./setup.sh
```

This script downloads a fixed version of [uv](https://docs.astral.sh/uv/)
and uses it to create a virtual environment in the `.venv` directory,
with a fixed version of Python and exactly the package versions listed in `uv.lock`.
It also installs the [Typst](https://typst.app/) compiler in `.venv/bin`.
Everything is installed in the `.venv` directory, including the uv cache,
so you can remove it and run `setup.sh` again to start from scratch.

The script creates two ways to activate the environment:

- Run `./shell.sh` to start a subshell with the environment activated.
  Exit the subshell to return to your original environment.
- If you use [direnv](https://direnv.net/), run `direnv allow` once.
  The generated `.envrc` file then activates the environment
  when you `cd` into the repository.

Running only `source .venv/bin/activate` is not sufficient,
because the environment also sets a few variables, e.g. to make Typst use only its built-in fonts.

If you want to commit changes, activate the environment and
install the pre-commit hooks with [prek](https://prek.j178.dev/):

```bash
prek install
```

### Upgrading the environment

- To upgrade the Python packages, run `uv lock --upgrade` in the activated environment.
- To upgrade Python, uv or Typst, change the versions at the top of `setup.sh`.
  Also update the checksums of uv and Typst for all platforms.
  The comments in `setup.sh` list the settings in other files that must be kept consistent.

Then run `./setup.sh` again to install the new versions.

## Building the PDFs

Run the following command in the root of the repository, with the environment activated:

```bash
sb
```

This runs the [StepUp](https://reproducible-reporting.github.io/stepup-core/) workflow
in [`plan.py`](plan.py),
which creates a file `output/dmp-<name>.pdf` for each `projects/<name>.yaml`.
The file `output/dmp-template.pdf` shows what an empty DMP looks like.

If there have been commits since the last release,
the version in the PDFs includes the number of commits since that release and a commit hash.
The suffix `-dirty` means that the PDFs were built with uncommitted changes.

GitHub also builds the PDFs for every pull request, every push to `main` and every release.
You can download them, except `dmp-template.pdf`, without installing any software.
The PDFs of a release are attached to it on the
[Releases page](https://github.com/reproducible-reporting/dmp-template/releases).
For other builds,
open a build in the [Actions tab](https://github.com/reproducible-reporting/dmp-template/actions)
and look for "Artifacts" at the bottom of the page.
This requires a GitHub login, and GitHub removes these files after 90 days by default.

## Adding a new DMP

1. Copy the template, using a short name for your project
   with only lowercase letters, numbers and hyphens:

   ```bash
   cp projects/template.yaml projects/<name>.yaml
   ```

1. Fill in all fields in the new file.
   Leave the SPDX header at the top unchanged.

1. Add the authors of the DMP to [`AUTHORS.md`](AUTHORS.md), if they are not listed yet.

1. Add the DMP to the [list in this file](#data-management-plans-in-this-repository).

1. Commit your changes and build the PDF:

   ```bash
   git add projects/<name>.yaml AUTHORS.md README.md
   git commit -m "Add the DMP of <name>"
   sb
   ```

   The result is `output/dmp-<name>.pdf`.

## Contributions are welcome

If you would like to contribute, please read the general
[Guideline for Contribution to Reproducible Reporting](https://github.com/reproducible-reporting/.github/blob/main/CONTRIBUTING.md).
