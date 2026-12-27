#!/usr/bin/env Rscript
# Run the R code shown in the README, the website home page and the articles.
#
# Most articles use `eval: false` (R CMD check builds vignettes before the package is installed), so
# neither the site build nor R CMD check runs their code. This does, against the installed packages.
#
# Usage:  Rscript scripts/check-article-code.R [file ...]     (default: the files listed below)
# Needs:  mediationverse and the packages in `needed`, installed.
# Exit status: 0 = every expression ran, 1 = an example failed or a file has no R code,
#              2 = a needed package is missing.
#
# Not covered: vignettes/contributing.Rmd (templates, not runnable examples), and calls that install
# packages or use the network, which are listed as skipped.

default_files <- c(
  "README.md",
  "pkgdown/index.md",
  "vignettes/getting-started.qmd",
  "vignettes/which-package.qmd",
  "vignettes/first-analysis.qmd",
  "vignettes/mediationverse-workflow.qmd"
)
needed <- c(
  "mediationverse", "medfit", "RMediation", "probmed", "medrobust", "medsim", "lavaan"
)
skipped_calls <- c(
  "install.packages", "pak", "install_github", "mediationverse_update"
)

# Blank out everything but R code, so parse errors and results keep the document's line numbers.
r_code_only <- function(lines) {
  open <- grepl("^```(r|\\{r[^}]*\\})\\s*$", lines)
  fence <- grepl("^```", lines)
  inside <- keep <- FALSE
  for (i in seq_along(lines)) {
    if (fence[i]) {
      keep <- !inside && open[i]
      inside <- !inside
      lines[i] <- ""
    } else if (!(inside && keep)) {
      lines[i] <- ""
    }
  }
  lines
}

# Does the expression install packages or look up versions online?
is_skipped <- function(expr) {
  any(skipped_calls %in% all.names(expr)) ||
    (is.call(expr) && isTRUE(as.list(expr)[["updates"]]))
}

# The README and Getting Started use `mydata` as a stand-in for the reader's own data.
example_data <- function(n = 200) {
  set.seed(1)
  x <- stats::rbinom(n, 1, 0.5)
  covariate <- stats::rnorm(n)
  m <- 0.5 * x + 0.3 * covariate + stats::rnorm(n)
  data.frame(X = x, C = covariate, M = m, Y = 0.4 * m + 0.2 * x + stats::rnorm(n))
}

check_file <- function(file) {
  exprs <- parse(text = r_code_only(readLines(file, encoding = "UTF-8")), keep.source = TRUE)
  lines <- vapply(attr(exprs, "srcref"), function(ref) ref[[1]], integer(1))
  assign("mydata", example_data(), envir = globalenv())
  grDevices::pdf(NULL)

  ran <- skipped <- failed <- 0L
  for (i in seq_along(exprs)) {
    if (is_skipped(exprs[[i]])) {
      skipped <- skipped + 1L
      cat(sprintf("skip  %s:%d  %s\n", file, lines[i], deparse(exprs[[i]])[1]))
      next
    }
    ran <- ran + 1L
    tryCatch(
      utils::capture.output(suppressMessages(suppressWarnings({
        out <- withVisible(eval(exprs[[i]], globalenv()))
        if (out$visible) print(out$value)
      }))),
      error = function(e) {
        failed <<- failed + 1L
        cat(sprintf(
          "FAIL  %s:%d  %s\n      %s\n",
          file, lines[i], deparse(exprs[[i]])[1], conditionMessage(e)
        ))
      }
    )
  }
  cat(sprintf("%s: %d ran, %d skipped, %d failed\n", file, ran, skipped, failed))
  if (ran == 0L) cat(sprintf("FAIL  %s: no R code was run\n", file))
  failed == 0L && ran > 0L
}

args <- commandArgs(trailingOnly = TRUE)
# Internal: `--one FILE` runs a single file in this process.
if (length(args) == 2L && args[1] == "--one") {
  quit(status = if (check_file(args[2])) 0L else 1L)
}

missing <- needed[!vapply(needed, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0L) {
  message("Not installed: ", paste(missing, collapse = ", "))
  quit(status = 2L)
}
versions <- vapply(needed, function(p) as.character(utils::packageVersion(p)), character(1))
cat(paste(needed, versions, collapse = ", "), "\n\n", sep = "")

# One R process per file, so no article relies on packages or objects from another.
script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1])
files <- if (length(args) > 0L) args else default_files
status <- vapply(files, function(file) {
  system2(file.path(R.home("bin"), "Rscript"), shQuote(c(script, "--one", file)))
}, integer(1))
if (any(status != 0L)) {
  message("Examples failed in: ", paste(files[status != 0L], collapse = ", "))
  quit(status = 1L)
}
cat("\nAll examples ran.\n")
