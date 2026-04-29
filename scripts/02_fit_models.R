# ============================================================================
# SCRIPT: 02_fit_models.R
# PURPOSE: Fit statistical models to cleaned data, generate tidy coefficient
#          tables, compute diagnostics, and create summary statistics by
#          habitat and year.
#
# INPUTS:
#   data/processed/analysis_dataset.csv - Cleaned survey data
#
# OUTPUTS:
#   results/habitat_summary.csv - Summary statistics grouped by habitat × year
#   results/model_coefficients.csv - Model coefficients with confidence intervals
#   results/model_diagnostics.csv - Model fit statistics (R², F-stat, etc.)
#
# MODEL FORMULA:
#   log1p(cpue) ~ year + sst_c + richness + habitat
#
#   This model predicts CPUE (log-transformed) from:
#   - year (temporal trend)
#   - sst_c (environmental covariate: sea surface temperature)
#   - richness (biological covariate: species richness)
#   - habitat (categorical factor comparing three habitats)
#
#   Note: We use log1p() to handle zero CPUE values without taking log(0).
#
# PHILOSOPHY:
#   We intentionally keep this model simple for teaching purposes. In real
#   analysis, you might add interactions, random effects, or model selection.
#   The tidyverse workflow (dplyr) and broom package make model output
#   machine-readable (tidy data frames) rather than printed summaries.
# ============================================================================

source("scripts/00_setup.R")
source("R/utils.R")

library(broom)
library(dplyr)
library(readr)
library(tibble)

processed_data_path <- repo_path("data", "processed", "analysis_dataset.csv")
results_dir <- repo_path("results")
habitat_summary_path <- file.path(results_dir, "habitat_summary.csv")
coefficients_path <- file.path(results_dir, "model_coefficients.csv")
diagnostics_path <- file.path(results_dir, "model_diagnostics.csv")

create_dir(results_dir)

# Load cleaned data and re-factor habitat to ensure correct level order
# (defensive coding: ensures factor is set correctly even if data source changes)
analysis_data <- readr::read_csv(processed_data_path, show_col_types = FALSE) |>
  dplyr::mutate(
    habitat = factor(habitat, levels = c("Seagrass", "Kelp", "Reef"))
  )

# Fit linear regression model.
# Model will estimate separate intercepts for each habitat via factor encoding.
cpue_model <- stats::lm(
  log1p(cpue) ~ year + sst_c + richness + habitat,
  data = analysis_data
)

# Generate tidy summaries of model output using broom package.
# broom::tidy() converts model output to machine-readable data frames.

# Group data by habitat and year, compute descriptive statistics.
# This provides context for the model results.
habitat_summary <- analysis_data |>
  dplyr::group_by(year, habitat) |>
  dplyr::summarise(
    n_surveys = dplyr::n(),                           # Number of surveys
    mean_cpue = round(mean(cpue), 2),                 # Average catch/effort
    sd_cpue = round(stats::sd(cpue), 2),              # Variability in CPUE
    mean_richness = round(mean(richness), 2),         # Average species count
    .groups = "drop"                                  # Drop grouping
  )

# Extract model coefficients as a tidy data frame.
# conf.int = TRUE adds 95% confidence intervals for each coefficient.
model_coefficients <- broom::tidy(cpue_model, conf.int = TRUE) |>
  # Round all numeric columns to 4 decimal places for readability
  dplyr::mutate(dplyr::across(where(is.numeric), ~ round(.x, 4)))

# Extract model fit statistics (R-squared, F-statistic, p-value).
# broom::glance() returns one row summarizing the overall model.
model_diagnostics <- broom::glance(cpue_model) |>
  tibble::as_tibble() |>
  dplyr::mutate(dplyr::across(where(is.numeric), ~ round(.x, 4)))

readr::write_csv(habitat_summary, habitat_summary_path)
readr::write_csv(model_coefficients, coefficients_path)
readr::write_csv(model_diagnostics, diagnostics_path)

announce_file(habitat_summary_path)
announce_file(coefficients_path)
announce_file(diagnostics_path)
