#' mediationverse: Ecosystem for Mediation Analysis in R
#'
#' @description
#' The mediationverse is a collection of R packages for mediation analysis.
#' This meta-package installs and attaches medfit, and helps you install, load,
#' check and update the other members.
#'
#' @details
#' ## Core Packages
#'
#' The mediationverse includes the following packages:
#'
#' - **medfit**: Infrastructure for model fitting, extraction, and bootstrap inference
#' - **probmed**: Probabilistic effect size (P_med)
#' - **RMediation**: Confidence intervals (DOP, MBCO, MC methods)
#' - **medrobust**: Sensitivity analysis for a misclassified treatment or mediator
#' - **medsim**: Simulation infrastructure for mediation research
#' - **missingmed**: Mediation analysis with multiple imputation and IPW for missing data
#'
#' ## Installation
#'
#' Install mediationverse (medfit comes with it), RMediation and probmed from
#' r-universe:
#' ```r
#' install.packages(
#'   c("mediationverse", "RMediation", "probmed"),
#'   repos = c(
#'     "https://data-wise.r-universe.dev",
#'     "https://cloud.r-project.org"
#'   )
#' )
#' ```
#'
#' For a fixed release or the development version, see
#' \code{vignette("getting-started", package = "mediationverse")}.
#'
#' ## Usage
#'
#' Attach medfit, the foundation package:
#' ```r
#' library(mediationverse)
#' ```
#'
#' Attach the other members with `library()` as you need them, or attach every
#' installed member at once:
#' ```r
#' mediationverse_attach_all()
#' ```
#'
#' Check installed packages:
#' ```r
#' mediationverse_packages()
#' ```
#'
#' Update all packages:
#' ```r
#' mediationverse_update()
#' ```
#'
#' ## Options
#'
#' - `mediationverse.quiet`: logical, default `FALSE`. Set to `TRUE` (for
#'   example in `~/.Rprofile`) to suppress the banner printed by
#'   `library(mediationverse)`. A failure to load medfit is still reported.
#'
#' ## Learn More
#'
#' - medfit: \url{https://data-wise.github.io/medfit/}
#' - probmed: \url{https://data-wise.github.io/probmed/}
#' - RMediation: \url{https://cran.r-project.org/package=RMediation}
#' - medrobust: \url{https://data-wise.github.io/medrobust/}
#' - medsim: \url{https://data-wise.github.io/medsim/}
#' - missingmed: \url{https://data-wise.github.io/missingmed/}
#'
#' @keywords internal
"_PACKAGE"

# Core packages are declared in Imports to ensure they're installed
# with mediationverse, but are attached via library() calls in .onAttach()
# rather than imported with :: or @importFrom. This is the standard
# meta-package pattern (see tidyverse). The R CMD check NOTE about
# "Namespaces in Imports field not imported from" is expected and harmless.

## usethis namespace: start
#' @importFrom medfit extract_mediation
## usethis namespace: end
NULL
