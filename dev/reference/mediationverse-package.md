# mediationverse: Ecosystem for Mediation Analysis in R

The mediationverse is a collection of R packages for mediation analysis.
This meta-package loads all core packages with a single
[`library()`](https://rdrr.io/r/base/library.html) command.

## Details

### Core Packages

The mediationverse includes the following packages:

- **medfit**: Infrastructure for model fitting, extraction, and
  bootstrap inference

- **probmed**: Probabilistic effect size (P_med)

- **RMediation**: Confidence intervals (DOP, MBCO, MC methods)

- **medrobust**: Sensitivity analysis for a misclassified treatment or
  mediator

- **medsim**: Simulation infrastructure for mediation research

- **missingmed**: Mediation analysis with multiple imputation and IPW
  for missing data

### Installation

Install mediationverse and medfit from r-universe:

    install.packages(
      "mediationverse",
      repos = c("https://data-wise.r-universe.dev", "https://cloud.r-project.org")
    )

Or install development versions from GitHub:

    pak::pak("Data-Wise/mediationverse")

### Usage

Load all packages:

    library(mediationverse)

Check installed packages:

    mediationverse_packages()

Update all packages:

    mediationverse_update()

### Options

- `mediationverse.quiet`: logical, default `FALSE`. Set to `TRUE` (for
  example in `~/.Rprofile`) to suppress the banner printed by
  [`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/).
  A failure to load medfit is still reported.

### Learn More

- medfit: <https://data-wise.github.io/medfit/>

- probmed: <https://data-wise.github.io/probmed/>

- RMediation: <https://cran.r-project.org/package=RMediation>

- medrobust: <https://data-wise.github.io/medrobust/>

- medsim: <https://data-wise.github.io/medsim/>

- missingmed: <https://data-wise.github.io/missingmed/>

## See also

Useful links:

- <https://Data-Wise.github.io/mediationverse/>

- <https://github.com/Data-Wise/mediationverse>

- Report bugs at <https://github.com/Data-Wise/mediationverse/issues>

## Author

**Maintainer**: Davood Tofighi <dtofighi@gmail.com>
([ORCID](https://orcid.org/0000-0001-8523-7776))

Authors:

- Davood Tofighi <dtofighi@gmail.com>
  ([ORCID](https://orcid.org/0000-0001-8523-7776))
