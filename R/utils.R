repo_path <- function(...) {
  root <- getwd()

  if (!file.exists(file.path(root, "README.md"))) {
    stop("Run this script from the repository root.", call. = FALSE)
  }

  file.path(root, ...)
}

create_dir <- function(path) {
  if (!dir.exists(path)) {
    dir.create(path, recursive = TRUE, showWarnings = FALSE)
  }

  invisible(path)
}

announce_file <- function(path) {
  message("Wrote ", normalizePath(path, winslash = "/", mustWork = FALSE))
}
