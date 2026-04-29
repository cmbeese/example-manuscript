# ============================================================================
# SCRIPT: 00_setup.R
# PURPOSE: Bootstrap the project environment by activating renv and ensuring
#          all required packages are installed and available.
#
# WORKFLOW:
#   1. Set CRAN repository URL for package downloads
#   2. Activate renv if it exists (isolated project library)
#   3. Check for required packages; install if missing
#   4. Restore from renv.lock if available (reproducible versions)
#   5. Validate all packages are now available; error if any still missing
#
# PHILOSOPHY:
#   This script ensures lab members can reproduce the analysis by guaranteeing
#   the exact same package versions run on first execution. Following the
#   principles of Lowndes et al. (2017) and Wilson et al. (2017), we use
#   renv to lock dependency versions across machines and time.
# ============================================================================

options(repos = c(CRAN = "https://cloud.r-project.org"))

if (file.exists("renv/activate.R")) {
  source("renv/activate.R")
}

if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}

required_packages <- c(
  "broom",
  "dplyr",
  "ggplot2",
  "knitr",
  "lintr",
  "readr",
  "rmarkdown",
  "tibble"
)

missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) > 0) {
  if (file.exists("renv.lock")) {
    renv::restore(prompt = FALSE)
  } else {
    renv::install(missing_packages)
  }
}

missing_after_restore <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_after_restore) > 0) {
  stop(
    "Missing required packages after renv restore: ",
    paste(missing_after_restore, collapse = ", "),
    call. = FALSE
  )
}
