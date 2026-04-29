# ============================================================================
# SCRIPT: 01_clean_data.R
# PURPOSE: Load raw survey data, standardize variable types and formats,
#          create derived fields, and output a clean analysis-ready dataset.
#
# INPUTS:
#   data/raw/fish_surveys.csv - Original untouched source data
#
# OUTPUTS:
#   data/processed/analysis_dataset.csv - Cleaned data ready for modeling
#
# TRANSFORMATIONS:
#   - Trim whitespace from site names
#   - Convert habitat to ordered factor with consistent levels
#   - Standardize numeric types (cpue, sst_c as double; year, richness as int)
#   - Assign unique survey_id via row number for traceability
#   - Create standardized_cpue (CPUE normalized to dataset mean)
#   - Sort by year, site, habitat for reproducible row order
#
# PHILOSOPHY:
#   We keep the raw file completely untouched (read-only immutable)
#   and create one single cleaned dataset. This follows best practices from
#   Wilson et al. (2017) and Lowndes et al. (2017): preserve raw data,
#   document transformations explicitly, and version control the script.
# ============================================================================

source("scripts/00_setup.R")
source("R/utils.R")

library(dplyr)
library(readr)

raw_data_path <- repo_path("data", "raw", "fish_surveys.csv")
processed_data_path <- repo_path("data", "processed", "analysis_dataset.csv")

create_dir(dirname(processed_data_path))

# Load raw data and apply a tidyverse-style pipeline of transformations.
# Each mutate() call handles one type of cleaning step.
analysis_data <- readr::read_csv(raw_data_path, show_col_types = FALSE) |>
  dplyr::mutate(
    # Remove leading/trailing whitespace from site names
    site = trimws(site),
    # Convert habitat to factor with explicit levels (preserves order and
    # prevents undefined new levels from breaking downstream code)
    habitat = factor(habitat, levels = c("Seagrass", "Kelp", "Reef")),
    # Coerce year to integer (year should never be fractional)
    year = as.integer(year),
    # Ensure CPUE, temperature are numeric (handles non-standard formats)
    cpue = as.numeric(cpue),
    sst_c = as.numeric(sst_c),
    # Species richness must be integer count
    richness = as.integer(richness),
    # Create unique identifier for each survey row for traceability
    # (useful for cross-referencing back to raw data if needed)
    survey_id = dplyr::row_number(),
    # Normalize CPUE to dataset mean for relative comparisons
    # (useful for comparing habitats on a common scale)
    standardized_cpue = round(cpue / mean(cpue), 3)
  ) |>
  # Sort by year, site, habitat to ensure reproducible row order
  # (important for version control and diffing)
  dplyr::arrange(year, site, habitat)

readr::write_csv(analysis_data, processed_data_path)

announce_file(processed_data_path)
