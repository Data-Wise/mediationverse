# Internal registry of mediationverse ecosystem members.
#
# Single source of truth for the member list, GitHub repositories, install
# sources and minimum versions. Everything that needs to know "which packages
# are in the ecosystem" reads from here instead of hardcoding its own vector.
#
# Columns:
#   package     Package name.
#   repo        GitHub repository ("owner/name").
#   source      Where the recommended install comes from: "CRAN", "GitHub" or
#               "r-universe". Every member uses r-universe: all of them resolve
#               together there, while missingmed pins an exact GitHub RMediation
#               and CRAN's RMediation is below the minimum (checked 2026-12-27).
#   core        TRUE for ecosystem members, FALSE for mediationverse itself.
#   min_version Minimum version the ecosystem requires (NA when none is
#               declared). Below this the checks fail. For medfit it is 0.5.0,
#               the first version with two result-changing fixes (serial
#               te()/pm() and confint(parm = "paths")); mediationverse's
#               DESCRIPTION requires the same, and CRAN's 0.21.3 meets it
#               (checked 2026-12-27).
#               RMediation's 1.12.2 is the first version whose
#               ci_mediation_data() is right for serial and interaction fits
#               (releases since 1.5.0 gave a wrong indirect effect silently).
#
# Row order is the order members are listed to users: mediationverse first,
# then the core members.

#' @noRd
mv_registry <- function() {
  data.frame(
    package = c(
      "mediationverse", "medfit", "probmed", "RMediation",
      "medrobust", "medsim", "missingmed"
    ),
    repo = c(
      "Data-Wise/mediationverse", "Data-Wise/medfit", "Data-Wise/probmed",
      "Data-Wise/rmediation", "Data-Wise/medrobust", "Data-Wise/medsim",
      "Data-Wise/missingmed"
    ),
    source = "r-universe",
    core = c(FALSE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
    min_version = c(NA, "0.5.0", NA, "1.12.2", NA, NA, NA),
    stringsAsFactors = FALSE
  )
}

# Names of the six core ecosystem members (excludes mediationverse itself).
#' @noRd
mv_core_packages <- function() {
  reg <- mv_registry()
  reg$package[reg$core]
}

# Names of every registered package, mediationverse first.
#' @noRd
mv_all_packages <- function() {
  mv_registry()$package
}

# Named character vector: package -> "Data-Wise/<repo>".
#' @noRd
mv_repos <- function() {
  reg <- mv_registry()
  repos <- reg$repo
  names(repos) <- reg$package
  repos
}

# The Data-Wise r-universe, and the CRAN mirror used when none is set.
#' @noRd
mv_universe <- function() "https://data-wise.r-universe.dev"

#' @noRd
mv_cran_mirror <- function() "https://cloud.r-project.org"

# Code that installs `packages` from r-universe, for hints and error messages.
#' @noRd
mv_install_code <- function(packages) {
  pkgs <- sprintf("\"%s\"", packages)
  if (length(pkgs) > 1L) {
    pkgs <- sprintf("c(%s)", paste(pkgs, collapse = ", "))
  }
  sprintf(
    "install.packages(%s, repos = c(\"%s\", \"%s\"))",
    pkgs, mv_universe(), mv_cran_mirror()
  )
}

# Recommended install source for one package.
#' @noRd
mv_source <- function(package) {
  reg <- mv_registry()
  reg$source[match(package, reg$package)]
}

# Optional (Suggests-level) dependencies that gate a feature of a member.
# `min_version` is the minimum the owner declares in its DESCRIPTION
# (RMediation: OpenMx (>= 2.13), verified 2026-11-16).
#' @noRd
mv_optional_deps <- function() {
  data.frame(
    package = "OpenMx",
    owner = "RMediation",
    feature = "mbco()",
    min_version = "2.13",
    stringsAsFactors = FALSE
  )
}
