# Example Manuscript Repository

This repository is an R-only example of a publication-ready manuscript project
for a marine ecology or fisheries lab. It is designed to be easy to open in
RStudio, understand quickly, and rerun from raw data through figures and
manuscript output.

The structure and workflow are intentionally aligned with the reproducibility
principles in Wilson et al. (2017), Lowndes et al. (2017), Chapter 4 of the
Mathematical Marine Ecology course GitHub notes, and Chapter 2 of Cuddington,
Edwards, and Ingalls (2022).

## What this repository demonstrates

- a clear separation between raw data, processed data, scripts, results, and
  manuscript files
- an RStudio-first workflow for lab members who only work in R
- package management with `renv`
- tidyverse-style scripts with readable names and consistent formatting
- simple, documented analysis outputs that can be reused in a manuscript

## Repository structure

```text
example-manuscript/
|- .Rprofile
|- .lintr
|- example-manuscript.Rproj
|- README.md
|- LICENSE
|- CITATION.cff
|- CONTRIBUTING.md
|- CODE_OF_CONDUCT.md
|- Makefile
|- renv/
|- renv.lock
|- R/
|  |- utils.R
|- data/
|  |- raw/
|  |  |- README.md
|  |  |- fish_surveys.csv
|  |- processed/
|  |  |- README.md
|  |- metadata/
|     |- data_dictionary.csv
|- scripts/
|  |- 00_setup.R
|  |- 00_run_all.R
|  |- 01_clean_data.R
|  |- 02_fit_models.R
|  |- 03_make_figures.R
|  |- 04_render_manuscript.R
|  |- 05_lint_project.R
|- results/
|  |- README.md
|- outputs/
|  |- figures/
|     |- README.md
|- manuscript/
|  |- manuscript.Rmd
|  |- references.bib
```

## Recommended workflow in RStudio

1. Open `example-manuscript.Rproj`.
2. Run `source("scripts/00_setup.R")` once to activate `renv` and restore
   packages if needed.
3. Run `source("scripts/00_run_all.R")` to generate the processed data,
   results, and figures.
4. Run `source("scripts/04_render_manuscript.R")` if you want to render the
   manuscript.
5. Run `source("scripts/05_lint_project.R")` to check script style.

For users comfortable with the command line, `make all` still runs the analysis
workflow.

## Example outputs

Running the workflow creates:

- `data/processed/analysis_dataset.csv`
- `results/habitat_summary.csv`
- `results/model_coefficients.csv`
- `results/model_diagnostics.csv`
- `outputs/figures/cpue_by_habitat.png`

## Reproducibility choices in this example

- `data/raw/` holds the untouched source data
- `data/processed/` holds derived analysis-ready files
- `renv` records the R package environment
- scripts are numbered in run order
- figures and tables are generated, not edited manually
- manuscript text is separate from scripts and outputs

## Style and linting

The R scripts are written to be consistent with the tidyverse style guide:

- snake_case object names
- short, readable pipelines
- explicit, informative file names
- line lengths and formatting compatible with `lintr`

The `.lintr` file excludes generated folders and applies a stricter line length
check to reinforce readable code.

## Notes for a real lab project

- Replace the synthetic dataset with the real study data.
- Expand the data dictionary with all measured variables.
- Add a project-specific README section on sampling design and data access.
- Add archive or repository DOIs once the project is published.
- Keep sensitive or embargoed data out of the repository and document how they
  can be requested.

## Contact

For a real manuscript repository, replace this section with the corresponding
author's contact details, ORCID, and data access notes.
