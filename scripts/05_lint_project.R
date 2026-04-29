# ============================================================================
# SCRIPT: 05_lint_project.R
# PURPOSE: Check R code style compliance using lintr package.
#
# LINTING RULES:
#   - Line length: Maximum 80 characters per line
#   - Indentation: 2 spaces (no tabs)
#   - Naming: snake_case for variables and functions
#   - Whitespace: No trailing blank lines or extra spaces
#   - See .lintr file for complete configuration
#
# OUTPUTS:
#   - Prints list of violations if any found
#   - Prints "No lint issues found." if code is clean
#
# PHILOSOPHY:
#   Consistent style improves readability and maintainability. Following
#   the tidyverse style guide (https://style.tidyverse.org/) makes code
#   accessible to collaborators and easier to debug. lintr automation
#   catches style issues that manual review might miss.
#
# EXCLUDED FOLDERS:
#   - renv/ (external package cache)
#   - outputs/, results/ (generated outputs, not source code)
# ============================================================================

source("scripts/00_setup.R")

lint_results <- lintr::lint_dir(
  path = ".",
  exclusions = c("renv", "outputs", "results")
)

if (length(lint_results) == 0) {
  message("No lint issues found.")
} else {
  print(lint_results)
}
