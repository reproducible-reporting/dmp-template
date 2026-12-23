#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2024 RepRep's DMP Template Authors <https://github.com/reproducible-reporting/dmp-template/blob/main/AUTHORS.md>
# SPDX-License-Identifier: CC-BY-NC-SA-4.0

"""Build one PDF for each projects/*.yaml."""

from stepup.core.api import run, static
from stepup.report.api import compile_typst

# All documents have the same version and date, taken from the last commit.
# StepUp does not track the Git history, so this step is rechecked in every build.
run(
    'echo "$(git describe --tags --match="v*.*" --always --dirty)'
    ' ($(LC_ALL=C git log -1 --date="format:%d %B %Y" --format=%cd))" > output/version.txt',
    shell=True,
    out="output/version.txt",
    recheck=True,
)

static("dmp_template.typ")
for path_fields in static("projects/*.yaml"):
    compile_typst(
        "dmp_template.typ",
        f"output/dmp-{path_fields.stem}.pdf",
        sys_input_paths={"fields": path_fields, "version": "output/version.txt"},
    )
