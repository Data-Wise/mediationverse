#!/usr/bin/env Rscript
# Check the install instructions: every page shows the same main command, and that command works.
#
# Usage:  Rscript scripts/check-install.R [--offline]
# Needs:  mediationverse and pak, installed; a network connection unless --offline.
# Exit status: 0 = all good, 1 = a page differs or the packages do not resolve.
#
# Nothing is installed: pak only works out what it would install from r-universe.

main_pkgs <- c("mediationverse", "RMediation", "probmed")
main_repos <- c("https://data-wise.r-universe.dev", "https://cloud.r-project.org")
# Pages that show the main command, and how many times.
pages <- c(
  "README.md" = 2L,
  "pkgdown/index.md" = 1L,
  "vignettes/getting-started.qmd" = 1L,
  "R/mediationverse-package.R" = 1L
)

problems <- character(0)
problem <- function(...) problems <<- c(problems, sprintf(...))

# Every R code block of a page, as text. Roxygen comments are read without their prefix.
r_blocks <- function(file) {
  lines <- sub("^#' ?", "", readLines(file, encoding = "UTF-8"))
  fence <- which(grepl("^```", lines))
  starts <- fence[seq_along(fence) %% 2L == 1L]
  ends <- fence[seq_along(fence) %% 2L == 0L]
  keep <- grepl("^```(r|\\{r[^}]*\\})\\s*$", lines[starts])
  Map(function(from, to) lines[seq_len(to - from - 1L) + from], starts[keep], ends[keep])
}

# install.packages() calls in a page that install mediationverse.
main_calls <- function(file) {
  exprs <- unlist(lapply(r_blocks(file), function(b) as.list(parse(text = b))))
  Filter(function(e) {
    is.call(e) && identical(e[[1]], quote(install.packages)) && "mediationverse" %in% eval(e[[2]])
  }, exprs)
}

for (file in names(pages)) {
  calls <- main_calls(file)
  if (length(calls) != pages[[file]]) {
    problem("%s: expected the main install command %d time(s), found %d", file, pages[[file]], length(calls))
  }
  for (call in calls) {
    same <- identical(eval(call[[2]]), main_pkgs) && identical(unname(eval(call$repos)), main_repos)
    if (!same) problem("%s: the install command differs: %s", file, paste(deparse(call), collapse = " "))
  }
}

# "Data-Wise/mediationverse" without a version installs whatever main holds, which is easy to mislabel.
docs <- c("README.md", "pkgdown/index.md", list.files("vignettes", "[.](qmd|Rmd)$", full.names = TRUE),
          list.files("R", "[.]R$", full.names = TRUE))
for (file in docs) {
  lines <- readLines(file, encoding = "UTF-8")
  bad <- grep("(pak|install_github)\\(.*data-wise/mediationverse[\"']", lines, ignore.case = TRUE)
  for (i in bad) problem("%s:%d: add @dev or a release tag, or use the main command", file, i)
}

if (!"--offline" %in% commandArgs(trailingOnly = TRUE)) {
  registry <- mediationverse:::mv_registry()
  options(repos = c(datawise = main_repos[1], CRAN = main_repos[2]))
  deps <- tryCatch(pak::pkg_deps(registry$package), error = function(e) e)
  if (inherits(deps, "error")) {
    problem("pak cannot resolve all members together: %s",
            paste(conditionMessage(deps), if (!is.null(deps$parent)) conditionMessage(deps$parent)))
  } else {
    for (i in seq_len(nrow(registry))) {
      pkg <- registry$package[i]
      dep <- deps[deps$package == pkg, ]
      cat(sprintf("%-15s %s  %s\n", pkg, dep$version, dep$mirror))
      if (!identical(dep$mirror, main_repos[1])) problem("%s would not come from r-universe", pkg)
      min_version <- registry$min_version[i]
      if (!is.na(min_version) && package_version(dep$version) < min_version) {
        problem("%s %s on r-universe is below the minimum %s", pkg, dep$version, min_version)
      }
    }
  }
}

if (length(problems) > 0L) {
  cat(paste0("FAIL  ", problems, "\n"), sep = "")
  quit(status = 1L)
}
cat("Install instructions agree.\n")
