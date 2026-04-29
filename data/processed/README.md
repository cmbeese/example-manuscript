# Processed Data

Store cleaned, standardized datasets here.

## Philosophy

This folder contains intermediate data files that result from cleaning and
standardizing raw data. All transformations are documented in the script that
produced them (`scripts/01_clean_data.R`). Processed data is:

- **Reproducible**: Generated from raw data via version-controlled scripts
- **Documented**: Each file has a corresponding R script showing exactly how
  it was created
- **Disposable**: Can be regenerated anytime by running the scripts

## Files

- `analysis_dataset.csv`: Clean survey data ready for modeling and analysis
  - Created by: `scripts/01_clean_data.R`
  - Includes: All raw variables plus survey_id (unique identifier) and
    standardized_cpue (normalized to dataset mean)
  - Rows sorted by: year, site, habitat (reproducible order)

## Workflow

```
data/raw/fish_surveys.csv
         ↓ (scripts/01_clean_data.R)
data/processed/analysis_dataset.csv
         ↓ (scripts/02_fit_models.R, scripts/03_make_figures.R)
results/ and outputs/figures/
```
