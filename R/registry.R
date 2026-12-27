# Internal registry of mediationverse ecosystem members.
#
# Single source of truth for the member list, GitHub repositories, install
# sources and minimum versions. Everything that needs to know "which packages
# are in the ecosystem" reads from here instead of hardcoding its own vector.
#
# Columns:
#   package     Package name.
#   repo        GitHub repository ("owner/name"), also used for CRAN members
#               as an install hint.
#   source      Where the recommended install comes from: "CRAN" or "GitHub".
#   core        TRUE for ecosystem members, FALSE for mediationverse itself.
#   min_version Minimum version the ecosystem requires (NA when none is
#               declared). Below this the checks fail. For medfit it is 0.5.0,
#               the first version with two result-changing fixes (serial
#               te()/pm() and confint(parm = "paths")); mediationverse's
#               DESCRIPTION requires the same, and CRAN's 0.21.3 meets it
#               (checked 2026-12-27).
#               RMediation's 1.5.0 comes from missingmed's declared
#               constraint (checked against sibling DESCRIPTIONs 2026-11-16).
#   installed_by Member that installs this one itself, at a version it pins
#               (NA for none). missingmed's Remotes pin a GitHub RMediation
#               newer than CRAN's (checked 2026-12-27), so the CRAN version
#               must not be requested together with missingmed.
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
    source = c(
      "GitHub", "GitHub", "GitHub", "CRAN",
      "GitHub", "GitHub", "GitHub"
    ),
    core = c(FALSE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
    min_version = c(NA, "0.5.0", NA, "1.5.0", NA, NA, NA),
    installed_by = c(NA, NA, NA, "missingmed", NA, NA, NA),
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

# Which of `packages` another package in `packages` installs itself.
#' @noRd
mv_installed_with <- function(packages) {
  reg <- mv_registry()
  reg$package[reg$package %in% packages & reg$installed_by %in% packages]
}

# Names of packages whose recommended install source is CRAN.
#' @noRd
mv_cran_packages <- function() {
  reg <- mv_registry()
  reg$package[reg$source == "CRAN"]
}

# Names of packages whose recommended install source is GitHub.
#' @noRd
mv_github_packages <- function() {
  reg <- mv_registry()
  reg$package[reg$source == "GitHub"]
}

# Recommended install source ("CRAN" or "GitHub") for one package.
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
