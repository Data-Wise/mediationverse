# mediationverse <img src="man/figures/logo.png" align="right" height="139" />

> Unified ecosystem for mediation analysis in R: fit a mediation model, get confidence intervals, and check your install in a few lines.

<!-- badges: start -->
**Install and cite:**
[![r-universe version](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fdata-wise.r-universe.dev%2Fapi%2Fpackages%2Fmediationverse&query=%24.Version&label=r-universe&color=0b5d5e&labelColor=49465f)](https://data-wise.r-universe.dev/mediationverse)
[![GitHub release](https://img.shields.io/github/v/release/Data-Wise/mediationverse?label=GitHub&color=0b5d5e&labelColor=49465f)](https://github.com/Data-Wise/mediationverse/releases/latest)
[![License](https://img.shields.io/badge/license-GPL--3-0b5d5e?labelColor=49465f)](https://github.com/Data-Wise/mediationverse/blob/main/LICENSE.md)<br>
**Health:**
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![Repo status](https://www.repostatus.org/badges/latest/wip.svg)](https://www.repostatus.org/#wip)
[![R-CMD-check](https://img.shields.io/github/actions/workflow/status/Data-Wise/mediationverse/R-CMD-check.yaml?branch=main&label=R-CMD-check)](https://github.com/Data-Wise/mediationverse/actions/workflows/R-CMD-check.yaml)
[![website](https://img.shields.io/github/actions/workflow/status/Data-Wise/mediationverse/pkgdown.yaml?branch=main&label=website)](https://github.com/Data-Wise/mediationverse/actions/workflows/pkgdown.yaml)
[![Commits since release](https://img.shields.io/github/commits-since/Data-Wise/mediationverse/latest/dev?label=dev%20since%20release)](https://github.com/Data-Wise/mediationverse/compare/main...dev)
<!-- badges: end -->

## First 30 Seconds

```r
# 1. Install (medfit is installed with it; RMediation is opt-in)
pak::pak(c("Data-Wise/mediationverse", "RMediation"))

# 2. Load (attaches the foundation package, medfit)
library(mediationverse)

# 3. Verify: prints all ecosystem packages, versions and install sources
mediationverse_sitrep()
```

**Next:** [A First Analysis in Four Calls](https://data-wise.github.io/mediationverse/articles/first-analysis.html)

## Overview

The **mediationverse** is a collection of R packages for mediation analysis, providing a unified ecosystem for:

- Model fitting and extraction
- Confidence interval estimation


## Quick Start

```r
# Install mediationverse (medfit comes with it), plus RMediation (opt-in: it is
# not installed automatically with mediationverse)
pak::pak(c("Data-Wise/mediationverse", "RMediation"))

# Load foundation package + packages you need
library(mediationverse)  # Loads medfit (foundation)
library(RMediation)      # For confidence intervals

# Fit mediation models
fit_m <- lm(M ~ X + C, data = mydata)
fit_y <- lm(Y ~ X + M + C, data = mydata)
med_data <- extract_mediation(fit_m, model_y = fit_y,
                               treatment = "X", mediator = "M")

# Get confidence intervals
ci_result <- ci(med_data, type = "dop")
```

### Verify your installation

```r
# Prints a situation report of all ecosystem packages, their versions,
# the recommended install source, and where each copy was actually installed from
mediationverse_sitrep()

# Also check minimum versions, optional dependencies and function conflicts
mediationverse_sitrep(checks = TRUE)

# Check the installed members still work together (fits a small analysis through RMediation and probmed)
mediationverse_sitrep(contracts = TRUE)

# Look up newer versions (contacts CRAN and r-universe), then update only what is behind
mediationverse_sitrep(updates = TRUE)
mediationverse_update(only_outdated = TRUE, dry_run = TRUE)  # preview
mediationverse_update(only_outdated = TRUE)
```

### Session helpers

```r
# Latest released versions' NEWS for every installed member (default: 3 versions)
mediationverse_news(n = 2)

# Attach every installed member at once (library(mediationverse) attaches medfit only)
mediationverse_attach_all()

# In ~/.Rprofile: silence the banner printed by library(mediationverse)
options(mediationverse.quiet = TRUE)
```

## Installation

### From r-universe (recommended)

The whole ecosystem is available as pre-built binaries at the
[Data-Wise r-universe](https://data-wise.r-universe.dev/mediationverse) — no
compiler needed, and GitHub-only packages resolve automatically:

```r
install.packages(
  "mediationverse",
  repos = c("https://data-wise.r-universe.dev", "https://cloud.r-project.org")
)
```

### From GitHub (development)

```r
# Install via pak. This also installs medfit from GitHub (it is listed in
# Remotes), which can be newer than the CRAN release.
pak::pak("Data-Wise/mediationverse")
```

### From CRAN (future)

```r
# Planned — once mediationverse itself is submitted to CRAN
install.packages("mediationverse")
```

## Usage

### Loading Packages

The mediationverse uses **selective loading**: only the foundation package (`medfit`) is loaded by default. Load other packages as needed for your analysis.

```r
library(mediationverse)
#> ── Attaching mediationverse ─────────────────── 0.5.1 ──
#> ✔ medfit 0.21.3 (foundation package)
#> ℹ Use library(probmed) for P_med effect size
#> ℹ Use library(RMediation) for DOP/MBCO inference
#> ℹ Use library(medrobust) for sensitivity analysis
#> ℹ Use library(medsim) for simulation utilities
#> ────────────────────────────────────────────────────────

# Load additional packages as needed
library(RMediation)   # For confidence intervals
```

**Why selective loading?**
- Clean namespace (avoids function conflicts)
- Only load what you need for your analysis
- `medfit` is always available (the shared foundation)

### Package Management

```r
# List installed packages and versions
mediationverse_packages()

# Update all packages
mediationverse_update()

# Check for function conflicts
mediationverse_conflicts()

# Collect the citations of the installed packages (text or BibTeX)
mediationverse_citations()
```

### Complete Analysis Workflow

```r
# Load foundation and packages you need
library(mediationverse)  # Loads medfit (foundation)
library(RMediation)      # For confidence intervals

# 1. Fit mediation models (medfit - already loaded)
fit_m <- lm(M ~ X + C, data = mydata)
fit_y <- lm(Y ~ X + M + C, data = mydata)

# 2. Extract mediation structure (medfit)
med_data <- extract_mediation(fit_m, model_y = fit_y,
                               treatment = "X", mediator = "M")

# 3. Bootstrap inference (medfit)
# Parametric bootstrap of the indirect effect a * b
boot_result <- bootstrap_mediation(
  function(theta) theta[["a"]] * theta[["b"]],
  method = "parametric",
  mediation_data = med_data,
  n_boot = 2000,
  seed = 123
)

# 4. Get confidence intervals (RMediation)
ci_result <- ci(med_data, type = "dop")
```

## Documentation

### Getting Started
- [Quick Start Guide](https://data-wise.github.io/mediationverse/articles/getting-started.html)
- [Which Package Do I Need?](https://data-wise.github.io/mediationverse/articles/which-package.html)
- [A First Analysis in Four Calls](https://data-wise.github.io/mediationverse/articles/first-analysis.html)
- [Complete Workflow](https://data-wise.github.io/mediationverse/articles/mediationverse-workflow.html)

### Status & Planning
- [Package Status Dashboard](https://github.com/data-wise/mediationverse/blob/main/STATUS.md)
- [Development Roadmap](https://data-wise.github.io/mediationverse/articles/roadmap.html)
- [Contributing Guide](https://data-wise.github.io/mediationverse/articles/contributing.html)
- [Planning Hub](https://github.com/data-wise/mediation-planning/blob/main/PROJECT-HUB.md) — roadmap, specs, coordination
- [Ecosystem Coordination](https://github.com/data-wise/mediation-planning/blob/main/docs/ECOSYSTEM-COORDINATION.md)

### Package Documentation
- [medfit Documentation](https://data-wise.github.io/medfit/)
- [RMediation Documentation](https://data-wise.github.io/rmediation/)


## Package Ecosystem

The mediationverse follows a **modular architecture** with **selective loading** inspired by [tidyverse](https://tidyverse.org/) and [easystats](https://easystats.github.io/easystats/):

### Data Flow

```
User Data
   │
   ▼
fit_mediation() or lm()/glm()/lavaan::sem()
   │
   ▼
extract_mediation()  ──────►  MediationData object
   │                                  │
   ├──────────────┬───────────────────┘
   │              │
   ▼              ▼
RMediation::   medfit::
ci()           bootstrap_mediation()
   │              │
   └──────────────┘
          │
          ▼
  Results & Inference
```

### Core Packages

#### medfit: Foundation Infrastructure
**Purpose**: Unified S7-based infrastructure for mediation analysis
**Status**: On CRAN; GitHub releases can be newer. See the [release notes](https://data-wise.github.io/medfit/news/index.html)
**Provides**:
- S7 classes: `MediationData`, `InteractionMediationData`, `SerialMediationData`, `ParallelMediationData`, `JointMediationData`, `ClusterMediationData`, `TwoLevelMediationData`, `TwoLevelParallelMediationData`, `SEMFit`, `BootstrapResult`
- Engines: `glm`, `lmer` (cluster-level treatment), `regmedint`, and `sem`, medfit's own ML SEM (latent mediators, linear and nonlinear constraints, estimators MLR, MLF, MLM, MLMV and MLMVS, `mbco_sem()`, `anova()`)
- Native two-level fits with `fit_sem(cluster = )` (experimental), with cluster-robust SEs
- Bounded FIML (numerically verified, not statistically admitted)
- Model extraction from lm/glm/lmer/lavaan; bootstrap inference (parametric, nonparametric, plugin)

**Links**: [Website](https://data-wise.github.io/medfit/) | [GitHub](https://github.com/data-wise/medfit) | [Issues](https://github.com/data-wise/medfit/issues)

#### RMediation: Confidence Intervals
**Purpose**: Asymmetric confidence intervals via Distribution of Product
**Status**: Stable on CRAN
**Provides**:
- Distribution of Product (DOP) method
- Monte Carlo (MC) confidence intervals
- MBCO tests of indirect effects
- Integration with standard R models

**Links**: [CRAN](https://cran.r-project.org/package=RMediation) | [Website](https://data-wise.github.io/rmediation/) | [GitHub](https://github.com/data-wise/rmediation)

## Ecosystem Status Dashboard

> **[View Full Dashboard](https://github.com/data-wise/mediationverse/blob/main/STATUS.md)** | **[Development Roadmap](https://data-wise.github.io/mediationverse/articles/roadmap.html)**

### Package Overview

The CRAN and Build columns are live badges.

| Package                                                         | CRAN                                                                                                            | Build                                                                                                                                                       | Website                                                                                                                              | Role                      |
| --------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------- |
| [**medfit**](https://cran.r-project.org/package=medfit)         | [![CRAN](https://img.shields.io/cran/v/medfit)](https://CRAN.R-project.org/package=medfit)               | [![Build](https://github.com/Data-Wise/medfit/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Data-Wise/medfit/actions)         | [![Docs](https://github.com/Data-Wise/medfit/actions/workflows/pkgdown.yaml/badge.svg)](https://Data-Wise.github.io/medfit/)         | **Foundation**            |
| [**RMediation**](https://cran.r-project.org/package=RMediation) | [![CRAN](https://img.shields.io/cran/v/RMediation)](https://CRAN.R-project.org/package=RMediation)       | [![Build](https://github.com/Data-Wise/rmediation/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Data-Wise/rmediation/actions) | [![Docs](https://github.com/Data-Wise/rmediation/actions/workflows/pkgdown.yaml/badge.svg)](https://Data-Wise.github.io/rmediation/) | Confidence Intervals      |


## Design Philosophy

Following principles from [tidyverse](https://design.tidyverse.org/) and [easystats](https://easystats.github.io/easystats/):

1. **Foundation Package**: medfit provides shared S7 infrastructure
2. **Specialized Packages**: Each package focuses on one methodological contribution
3. **Consistent API**: Unified interfaces across all packages
4. **Type Safety**: S7 classes ensure data integrity
5. **Low Dependencies**: Minimal external dependencies for stability
6. **Automated Testing**: Every package has a test suite and automated checks

## Contributing

The mediationverse is in active development. Contributions are welcome!

- **Report bugs**: [GitHub Issues](https://github.com/data-wise/mediationverse/issues)
- **Suggest features**: [GitHub Issues](https://github.com/data-wise/mediationverse/issues/new)
- **Contribute code**: See our [Contributing Guide](https://data-wise.github.io/mediationverse/articles/contributing.html)
- **Improve docs**: Submit pull requests

**Development Workflow**:
1. Fork the repository
2. Create a feature branch from `dev`
3. Make your changes with tests
4. Submit a pull request to `dev`


## Citation

If you use packages from the mediationverse in your research, please cite the individual packages:

```
Tofighi, D. (2026). medfit: Infrastructure for Mediation Model Fitting and
Extraction. R package. https://github.com/Data-Wise/medfit

Tofighi, D., & MacKinnon, D. P. (2011). RMediation: An R package for
mediation analysis confidence intervals. Behavior Research Methods, 43,
692-700. https://CRAN.R-project.org/package=RMediation
```

For the version you have installed, run `citation("medfit")`, or
`mediationverse_citations()` for every installed package.

## Related Ecosystems

The mediationverse draws inspiration from:

- [**tidyverse**](https://tidyverse.org/) - Cohesive data science packages
- [**easystats**](https://easystats.github.io/easystats/) - Statistical modeling ecosystem
- [**mlr3**](https://mlr3.mlr-org.com/) - Machine learning framework

## Code of Conduct

Please note that the mediationverse project is released with a [Contributor Code of Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html). By contributing to this project, you agree to abide by its terms.

## License

GPL (>= 3)

## Contact

**Maintainer**: Davood Tofighi (dtofighi@gmail.com)
**ORCID**: [0000-0001-8523-7776](https://orcid.org/0000-0001-8523-7776)

---

**Sources:**
- [tidyverse meta-package structure](https://github.com/tidyverse/tidyverse)
- [easystats ecosystem documentation](https://easystats.github.io/easystats/)
