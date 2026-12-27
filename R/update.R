#' Update mediationverse Packages
#'
#' @description
#' Updates the mediationverse packages to their versions on the
#' [Data-Wise r-universe](https://data-wise.r-universe.dev).
#'
#' @param packages Character vector of package names to update. Default is
#'   mediationverse and all its members.
#' @param ... Additional arguments passed to the installation function, such as
#'   `lib`. `repos` replaces your own repositories; r-universe always comes
#'   first.
#' @param only_outdated Logical. If `TRUE`, also skip members that are already
#'   at the r-universe version. Members that are not installed, or that cannot
#'   be loaded, are still installed. Default `FALSE`.
#' @param dry_run Logical. If `TRUE`, print what would be installed and return
#'   it without installing anything. Default `FALSE`.
#'
#' @details
#' The version of each package on r-universe is looked up first, so this needs
#' a network connection, also with `dry_run = TRUE`. If a version cannot be
#' read, the function stops and installs nothing.
#'
#' A package that is newer than the r-universe version, such as a development
#' version from GitHub, is kept and reported. To replace it, use
#' `install.packages()` or `pak::pak()` directly.
#'
#' Packages are installed with `pak::pak()` if pak is available, otherwise with
#' `utils::install.packages()`. Other dependencies come from your own
#' repositories (`getOption("repos")`).
#'
#' @return Invisibly returns a character vector of updated package names (with
#'   `dry_run = TRUE`, the names that would be updated).
#'
#' @examples
#' \dontrun{
#' # Update all packages
#' mediationverse_update()
#'
#' # Update specific packages
#' mediationverse_update(c("medfit", "probmed"))
#'
#' # Only what is outdated, and preview first
#' mediationverse_update(only_outdated = TRUE, dry_run = TRUE)
#' }
#'
#' @export
mediationverse_update <- function(packages = NULL, ..., only_outdated = FALSE,
                                  dry_run = FALSE) {
  for (arg in c("only_outdated", "dry_run")) {
    val <- get(arg)
    if (!is.logical(val) || length(val) != 1L || is.na(val)) {
      stop(sprintf("`%s` must be TRUE or FALSE.", arg), call. = FALSE)
    }
  }

  all_pkgs <- mv_all_packages()
  packages <- if (is.null(packages)) all_pkgs else unique(packages)
  invalid <- setdiff(packages, all_pkgs)
  if (length(invalid) > 0) {
    stop(
      "Unknown packages: ", paste(invalid, collapse = ", "), "\n",
      "Valid packages are: ", paste(all_pkgs, collapse = ", "),
      call. = FALSE
    )
  }

  dots <- list(...)
  lib <- dots[["lib"]]

  # Without a version from r-universe the installer could silently take an
  # older CRAN release, so stop before anything changes.
  latest <- vapply(packages, function(pkg) pkg_latest(pkg, mv_source(pkg)), character(1))
  if (anyNA(latest)) {
    stop(
      "Could not read the r-universe version of ",
      paste(packages[is.na(latest)], collapse = ", "), ". Nothing was installed.\n",
      "Check your connection to ", mv_universe(), " and try again.",
      call. = FALSE
    )
  }

  installed <- vapply(packages, installed_version, character(1), lib = lib)
  newer <- vapply(packages, function(pkg) {
    isTRUE(is_outdated(latest[[pkg]], installed[[pkg]]))
  }, logical(1))
  for (pkg in packages[newer]) {
    update_message(sprintf(
      "Keeping %s %s, which is newer than %s on r-universe.", pkg, installed[[pkg]], latest[[pkg]]
    ))
  }
  packages <- packages[!newer]

  # pak leaves a package at the right version alone, even when it cannot be
  # loaded, so a broken one needs a forced reinstall.
  current <- packages[vapply(packages, function(pkg) {
    isFALSE(is_outdated(installed[[pkg]], latest[[pkg]]))
  }, logical(1))]
  broken <- if (is.null(lib)) {
    current[vapply(current, function(pkg) identical(pkg_state(pkg), "broken"), logical(1))]
  }
  if (only_outdated) {
    packages <- setdiff(packages, setdiff(current, broken))
  }
  if (length(packages) == 0L) {
    update_message("All requested members are up to date.", "success")
    return(invisible(character(0)))
  }

  if (dry_run) {
    message("Dry run: nothing installed. Would install from r-universe:")
    for (pkg in packages) {
      from <- if (is.na(installed[[pkg]])) "(not installed)" else installed[[pkg]]
      message(sprintf("  %s %s -> %s", pkg, from, latest[[pkg]]))
    }
    return(invisible(packages))
  }

  user_repos <- if (is.null(dots[["repos"]])) getOption("repos") else dots[["repos"]]
  dots[["repos"]] <- NULL
  old <- options(repos = update_repos(user_repos))
  on.exit(options(old), add = TRUE)

  if (requireNamespace("pak", quietly = TRUE)) {
    update_message("Updating packages using pak...")
    # pak keeps its own copy of the package list, which can be older than the
    # versions looked up above. If the refresh fails, pak uses the old list and
    # the check below reports what is behind.
    tryCatch(pak::meta_update(), error = function(e) NULL)
    refs <- ifelse(packages %in% broken, paste0(packages, "?reinstall"), packages)
    do.call(pak::pak, c(list(refs), dots))
  } else {
    update_message("Updating packages using install.packages()...")
    do.call(utils::install.packages, c(list(packages), dots))
  }

  # install.packages() only warns when it fails, so look at what is installed.
  now <- vapply(packages, installed_version, character(1), lib = lib)
  behind <- vapply(packages, function(pkg) {
    !isFALSE(is_outdated(now[[pkg]], latest[[pkg]])) ||
      (pkg %in% broken && !identical(pkg_state(pkg), "ok"))
  }, logical(1))
  if (any(behind)) {
    why <- vapply(packages[behind], function(pkg) {
      if (is.na(now[[pkg]])) {
        sprintf("%s is not installed", pkg)
      } else if (isFALSE(is_outdated(now[[pkg]], latest[[pkg]]))) {
        sprintf("%s still cannot be loaded", pkg)
      } else {
        sprintf("%s is %s, but r-universe has %s", pkg, now[[pkg]], latest[[pkg]])
      }
    }, character(1))
    warning("Not everything was updated: ", paste(why, collapse = "; "), ".", call. = FALSE)
  }
  done <- packages[!behind]
  if (length(done) > 0L) {
    update_message(
      sprintf(
        "%d package%s now at the r-universe version", length(done), if (length(done) == 1L) "" else "s"
      ),
      "success"
    )
  }
  invisible(done)
}

# Version of an installed package without loading it, NA when it is absent.
# `lib` is the library the installer was asked to use, if any. Without it, look
# through .libPaths() in order: for a loaded package, packageVersion() would
# otherwise read the loaded copy, which can sit in a later library than the one
# just installed to.
#' @noRd
installed_version <- function(pkg, lib = NULL) {
  tryCatch(
    as.character(utils::packageVersion(pkg, lib.loc = if (is.null(lib)) .libPaths() else lib[1])),
    error = function(e) NA_character_
  )
}

# r-universe first, then the user's repositories. An unset CRAN mirror would
# make install.packages() stop in a non-interactive session.
#' @noRd
update_repos <- function(user) {
  user <- unlist(user)
  if (length(user) == 0L) {
    user <- c(CRAN = "@CRAN@")
  }
  user[user == "@CRAN@"] <- mv_cran_mirror()
  c(datawise = mv_universe(), user[sub("/+$", "", user) != mv_universe()])
}

# One line to the user, through cli when it is available.
#' @noRd
update_message <- function(text, type = c("info", "success")) {
  type <- match.arg(type)
  if (!requireNamespace("cli", quietly = TRUE)) {
    message(text)
  } else if (type == "success") {
    cli::cli_alert_success("{text}")
  } else {
    cli::cli_alert_info("{text}")
  }
}
