# ============================================================================
# SCRIPT: 04_render_manuscript.R
# PURPOSE: Convert R Markdown manuscript to HTML using rmarkdown.
#
# INPUTS:
#   manuscript/manuscript.Rmd - R Markdown template with code chunks
#
# OUTPUTS:
#   manuscript/manuscript.html - Rendered HTML document
#
# PROCESS:
#   1. Reads manuscript.Rmd
#   2. Executes all code chunks (analysis, plots, tables)
#   3. Inserts results into document
#   4. Converts to HTML
#   5. Saves to manuscript/ folder
#
# REQUIREMENTS:
#   - Pandoc (system dependency) must be installed
#   - Install via: brew install pandoc
#
# PHILOSOPHY:
#   Literate programming (embedded code + prose) ensures manuscript is
#   reproducible and always reflects current analysis. If data or code
#   changes, re-rendering automatically updates results and figures.
# ============================================================================

source("scripts/00_setup.R")
source("R/utils.R")

rendered_output <- rmarkdown::render(
  input = repo_path("manuscript", "manuscript.Rmd"),
  output_dir = repo_path("manuscript"),
  quiet = TRUE
)

announce_file(rendered_output)
