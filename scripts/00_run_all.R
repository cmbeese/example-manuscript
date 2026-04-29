# ============================================================================
# SCRIPT: 00_run_all.R
# PURPOSE: Execute the complete analysis pipeline from raw data to figures.
#
# WORKFLOW:
#   1. Setup: Ensure environment and packages are ready
#   2. Clean: Load raw data, standardize types, create analysis dataset
#   3. Model: Fit statistical models and generate summary tables
#   4. Figures: Create publication-ready visualizations
#
# USAGE:
#   source("scripts/00_run_all.R")  # Run from RStudio or R console
#   OR from terminal:
#   Rscript scripts/00_run_all.R
#
# NOTE:
#   Running this script in RStudio (vs. terminal) provides better error
#   messages and allows interactive debugging if something fails.
# ============================================================================

source("scripts/00_setup.R")

source("scripts/01_clean_data.R")
source("scripts/02_fit_models.R")
source("scripts/03_make_figures.R")
