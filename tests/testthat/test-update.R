test_that("mediationverse_update() errors on unknown package names", {
  expect_error(
    mediationverse_update("notapackage"),
    "Unknown packages"
  )
  expect_error(
    mediationverse_update(c("medfit", "totally_fake")),
    "Unknown packages"
  )
})

test_that("mediationverse_update() error message lists the offending package", {
  err <- tryCatch(
    mediationverse_update("notreal"),
    error = function(e) conditionMessage(e)
  )
  expect_match(err, "notreal")
})

test_that("mediationverse_update() error message lists all valid packages", {
  err <- tryCatch(
    mediationverse_update("notreal"),
    error = function(e) conditionMessage(e)
  )
  valid <- c("mediationverse", "probmed", "medrobust", "medsim", "missingmed", "RMediation", "medfit")
  for (pkg in valid) {
    expect_match(err, pkg, fixed = TRUE)
  }
})

test_that("mediationverse_update() knows all expected package names (validation whitelist)", {
  # Test the validation whitelist via the error message: valid packages are named
  # in the error when an *invalid* package is submitted.
  err <- tryCatch(
    mediationverse_update("__invalid__"),
    error = function(e) conditionMessage(e)
  )
  expected <- c("mediationverse", "medfit", "probmed", "RMediation", "medrobust", "medsim", "missingmed")
  for (pkg in expected) {
    expect_match(err, pkg, fixed = TRUE,
      label = paste("valid package listed in error:", pkg))
  }
})

## ---- a fake library and a fake r-universe (no network, no installs) ----------
## `installed` and `universe` are named version vectors. The mocked installer
## copies versions from the universe to the library, so tests check the outcome.

local_fake_library <- function(installed, universe, pak = TRUE, broken = character(),
                               installer = NULL, env = parent.frame()) {
  lib <- new.env()
  lib$installed <- installed
  lib$requested <- character()
  install <- function(pkgs, ...) {
    lib$requested <- c(lib$requested, pkgs)
    lib$repos <- getOption("repos")
    lib$args <- list(...)
    if (is.null(installer)) lib$installed[pkgs] <- universe[pkgs] else installer(lib, pkgs)
    invisible()
  }
  testthat::local_mocked_bindings(
    pkg_latest = function(pkg, source) {
      if (pkg %in% names(universe)) universe[[pkg]] else NA_character_
    },
    pkg_on_disk = function(pkg) pkg %in% names(lib$installed),
    pkg_installed = function(pkg) pkg %in% setdiff(names(lib$installed), broken),
    pkg_version = function(pkg) lib$installed[[pkg]],
    .env = env
  )
  real_require <- base::requireNamespace
  testthat::local_mocked_bindings(
    requireNamespace = function(package, ...) {
      if (identical(package, "pak")) pak else real_require(package, ...)
    },
    .package = "base", .env = env
  )
  if (pak) {
    testthat::local_mocked_bindings(pak = function(pkg, ...) install(pkg, ...),
                                    .package = "pak", .env = env)
  }
  testthat::local_mocked_bindings(install.packages = function(pkgs, ...) install(pkgs, ...),
                                  .package = "utils", .env = env)
  lib
}

# Run an update and return everything it said.
update_text <- function(...) {
  msgs <- character()
  withCallingHandlers(
    mediationverse_update(...),
    message = function(m) {
      msgs <<- c(msgs, conditionMessage(m))
      invokeRestart("muffleMessage")
    }
  )
  gsub("\\s+", " ", paste(msgs, collapse = " "))
}

universe <- c(mediationverse = "0.5.2", medfit = "0.28.0", probmed = "0.9.0", RMediation = "1.12.2",
              medrobust = "0.5.0", medsim = "0.7.0", missingmed = "0.12.3")

test_that("the default update brings every member to its r-universe version", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(c(medfit = "0.21.3", RMediation = "1.6.1"), universe)
  out <- suppressMessages(mediationverse_update())
  expect_identical(lib$installed[names(universe)], universe)
  expect_setequal(out, names(universe))
  expect_true(all(lib$requested %in% names(universe)))  # plain names, no GitHub refs
})

test_that("a member newer than r-universe is kept, not downgraded", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(c(medfit = "0.29.0", medsim = "0.5.1"), universe)
  txt <- update_text(c("medfit", "medsim"))
  expect_identical(lib$installed, c(medfit = "0.29.0", medsim = "0.7.0"))
  expect_match(txt, "medfit 0.29.0")
  expect_match(txt, "newer than 0.28.0")
})

test_that("nothing is installed when an r-universe version cannot be read", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(c(RMediation = "1.12.2"), universe["medfit"])
  expect_error(mediationverse_update(c("medfit", "RMediation")), "RMediation")
  expect_error(mediationverse_update("RMediation"), "[Nn]othing was installed")
  expect_error(mediationverse_update("RMediation", dry_run = TRUE), "r-universe")
  expect_length(lib$requested, 0)
})

test_that("r-universe comes first, the user's repositories follow, and the option is restored", {
  skip_if_not_installed("pak")
  mine <- c(CRAN = "https://cran.example.org")
  old <- options(repos = mine)
  on.exit(options(old))
  lib <- local_fake_library(character(), universe)
  suppressMessages(mediationverse_update("medfit"))
  expect_identical(unname(lib$repos), c("https://data-wise.r-universe.dev", "https://cran.example.org"))
  expect_identical(getOption("repos"), mine)

  lib <- local_fake_library(character(), universe, installer = function(...) stop("boom"))
  expect_error(suppressMessages(mediationverse_update("medfit")), "boom")
  expect_identical(getOption("repos"), mine)
})

test_that("update_repos() fills in an unset CRAN mirror and never lists r-universe twice", {
  uni <- "https://data-wise.r-universe.dev"
  cloud <- "https://cloud.r-project.org"
  expect_identical(unname(update_repos(c(CRAN = "@CRAN@"))), c(uni, cloud))
  expect_identical(unname(update_repos(NULL)), c(uni, cloud))
  expect_identical(unname(update_repos(c(paste0(uni, "/"), cloud))), c(uni, cloud))
})

test_that("a `repos` argument is used after r-universe and `lib` is passed on", {
  skip_if_not_installed("pak")
  target <- tempfile("lib")
  dir.create(target)
  on.exit(unlink(target, recursive = TRUE))
  lib <- local_fake_library(c(medfit = "0.28.0"), universe)
  suppressWarnings(suppressMessages(
    mediationverse_update("medfit", repos = "https://cran.example.org", lib = target, only_outdated = TRUE)
  ))
  # medfit is current in the default library, but absent from `lib`.
  expect_identical(lib$requested, "medfit")
  expect_identical(lib$args, list(lib = target))
  expect_identical(unname(lib$repos), c("https://data-wise.r-universe.dev", "https://cran.example.org"))
})

test_that("without pak, install.packages() is used with the same repositories", {
  lib <- local_fake_library(c(medfit = "0.21.3"), universe, pak = FALSE)
  suppressMessages(mediationverse_update(c("medfit", "missingmed", "RMediation")))
  expect_identical(lib$installed[["RMediation"]], "1.12.2")
  expect_identical(lib$repos[[1]], "https://data-wise.r-universe.dev")
})

test_that("a member the installer left behind is reported, not counted as updated", {
  lib <- local_fake_library(c(medfit = "0.21.3"), universe, pak = FALSE,
                            installer = function(lib, pkgs) lib$installed["medsim"] <- "0.7.0")
  expect_warning(
    out <- suppressMessages(mediationverse_update(c("medfit", "medsim"))),
    "medfit"
  )
  expect_identical(out, "medsim")
})

test_that("messages work without cli", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(c(medfit = "0.29.0"), universe)
  testthat::local_mocked_bindings(
    requireNamespace = function(package, ...) if (package == "cli") FALSE else TRUE,
    .package = "base"
  )
  txt <- update_text(c("medfit", "medsim"))
  expect_match(txt, "medfit 0.29.0, which is newer than 0.28.0")
  expect_match(txt, "Updated 1 package")
})

## ---- only_outdated and dry_run -----------------------------------------------

test_that("dry_run shows old and new versions and installs nothing", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(c(medfit = "0.21.3", RMediation = "1.13.0"), universe)
  txt <- update_text(c("medfit", "medsim", "RMediation"), dry_run = TRUE)
  expect_match(txt, "Dry run")
  expect_match(txt, "medfit 0.21.3 -> 0.28.0", fixed = TRUE)
  expect_match(txt, "medsim (not installed) -> 0.7.0", fixed = TRUE)
  expect_match(txt, "RMediation 1.13.0")
  expect_length(lib$requested, 0)
  expect_identical(
    suppressMessages(mediationverse_update(c("medfit", "medsim", "RMediation"), dry_run = TRUE)),
    c("medfit", "medsim")
  )
})

test_that("only_outdated skips current members but keeps missing and broken ones", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(
    c(medfit = "0.21.3", probmed = "0.9.0", medrobust = "0.5.0"), universe, broken = "medrobust"
  )
  out <- suppressMessages(mediationverse_update(
    c("medfit", "probmed", "medrobust", "medsim"), only_outdated = TRUE, dry_run = TRUE
  ))
  expect_identical(out, c("medfit", "medrobust", "medsim"))
})

test_that("only_outdated with everything current installs nothing", {
  skip_if_not_installed("pak")
  lib <- local_fake_library(universe, universe)
  txt <- update_text(only_outdated = TRUE)
  expect_match(txt, "up to date")
  expect_length(lib$requested, 0)
})

test_that("only_outdated and dry_run still validate package names first", {
  expect_error(
    mediationverse_update("notapackage", only_outdated = TRUE, dry_run = TRUE),
    "Unknown packages"
  )
})

test_that("only_outdated and dry_run must be TRUE or FALSE", {
  expect_error(mediationverse_update("medfit", dry_run = NA), "TRUE or FALSE")
  expect_error(mediationverse_update("medfit", only_outdated = "yes"), "TRUE or FALSE")
})
