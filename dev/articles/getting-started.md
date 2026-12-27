# Getting Started with mediationverse

**TL;DR**

- [Install](#installation) mediationverse, RMediation and probmed with
  one command.
- [`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/)
  attaches only `medfit`; load the other packages when you need them.
- [`mediationverse_sitrep()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_sitrep.md)
  shows what is installed; add `updates = TRUE` to see what is out of
  date.
- The core workflow is fit, extract, then choose an analysis (interval,
  effect size, sensitivity, bootstrap).

15 minutes · Beginner · 5 steps (install, load, manage, workflow,
design)

## Introduction

The **mediationverse** is a collection of R packages for mediation
analysis. It provides a unified ecosystem for model fitting, effect size
computation, confidence interval estimation, sensitivity analysis, and
simulation studies.

This vignette introduces the core concepts and shows how to get started
with the mediationverse ecosystem.

## Installation

``` r

install.packages(
  c("mediationverse", "RMediation", "probmed"),
  repos = c(
    "https://data-wise.r-universe.dev",
    "https://cloud.r-project.org"
  )
)
```

medfit comes with mediationverse. The packages come from the [Data-Wise
r-universe](https://data-wise.r-universe.dev), which offers ready-made
binaries for recent R versions on many systems; elsewhere R builds them
from source.

Add the other packages when you need them ([which
one?](https://Data-Wise.github.io/mediationverse/dev/articles/which-package.md)):

``` r

install.packages(
  c("missingmed", "medrobust", "medsim"),
  repos = c(
    "https://data-wise.r-universe.dev",
    "https://cloud.r-project.org"
  )
)
```

### Other versions

| You want | Command |
|----|----|
| A fixed [release](https://github.com/Data-Wise/mediationverse/releases), for example for a paper | `pak::pak("Data-Wise/mediationverse@v0.5.1")` |
| The development version | `pak::pak("Data-Wise/mediationverse@dev")` |

Both use [pak](https://pak.r-lib.org) (`install.packages("pak")`) and
build from source. They fix the version of mediationverse only; record
the others with
[`sessionInfo()`](https://rdrr.io/r/utils/sessionInfo.html) or a
lockfile.

Core packages in the ecosystem:

- **medfit** - Infrastructure (S7 classes, model fitting, extraction,
  bootstrap)
- **probmed** - Probabilistic effect size (P_med)
- **RMediation** - Confidence intervals (Distribution of Product, MBCO)
- **medrobust** - Sensitivity analysis for a misclassified treatment or
  mediator (bounds, falsification)
- **medsim** - Simulation infrastructure
- **missingmed** - Mediation with multiple imputation and IPW for
  missing data

## Loading the Ecosystem

The mediationverse uses **selective loading**: only the foundation
package (`medfit`) is loaded by default. This keeps your namespace clean
and lets you load only what you need.

``` r

library(mediationverse)

# Check what's installed and available
mediationverse_sitrep()
```

[`mediationverse_sitrep()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_sitrep.md)
prints a situation report of all ecosystem packages, their versions, and
installation sources — useful for diagnosing missing or outdated
packages.

Add `updates = TRUE` to look up the newest version of each installed
package (this contacts r-universe), and use
`mediationverse_update(only_outdated = TRUE)` to update only what is
behind (`dry_run = TRUE` previews it). An update never replaces a
package that is newer than the one on r-universe, such as a development
version.

Add `contracts = TRUE` to confirm the installed packages still work
together: it fits a small simulated analysis with
[`medfit::med()`](https://data-wise.github.io/medfit/reference/med.html)
and hands the fit to RMediation and probmed, reporting a failing row if
a hand-off breaks (it takes a few seconds and leaves your random-number
state alone).

Three more helpers cover everyday sessions:

``` r

mediationverse_news(n = 2)       # latest NEWS of every installed member
mediationverse_attach_all()      # attach every installed member at once
options(mediationverse.quiet = TRUE)  # silence the banner (e.g. in ~/.Rprofile)
```

[`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/)
attaches medfit and prints a short banner:

    ── Attaching mediationverse ─────────────────── 0.5.1 ──
    ✔ medfit 0.21.3 (foundation package)
    ℹ Use library(probmed) for P_med effect size
    ℹ Use library(RMediation) for DOP/MBCO inference
    ℹ Use library(medrobust) for sensitivity analysis
    ℹ Use library(medsim) for simulation utilities
    ────────────────────────────────────────────────────────

Load additional packages as needed for your analysis:

``` r

# Load packages you need
library(probmed)      # For probabilistic effect sizes
library(RMediation)   # For confidence intervals
library(medrobust)    # For sensitivity analysis
library(medsim)       # For simulation studies (if needed)
```

**Why selective loading?**

- **Clean namespace**: Avoids function name conflicts
- **Explicit**: You control which packages are loaded
- **Foundation always available**: `medfit` is loaded automatically
  because the other packages build on it or read its fitted objects

## Package Management

The mediationverse provides utility functions to manage the ecosystem:

### Check Installed Versions

``` r

# List all mediationverse packages with versions and status
mediationverse_packages()
```

### Update Packages

``` r

# Update all packages from GitHub/CRAN
mediationverse_update()
```

### Check for Conflicts

``` r

# Show function name conflicts between packages
mediationverse_conflicts()
```

## Core Workflow

The mediationverse follows a consistent workflow for mediation analysis.

First, load the packages you need (medfit is already loaded via
mediationverse):

``` r

library(probmed)      # For this example
library(RMediation)   # For this example
library(medrobust)    # For this example
```

### 1. Fit Models

Using `medfit` (already loaded), fit your mediator and outcome models:

``` r

# Fit models
fit_m <- lm(M ~ X + C, data = mydata)
fit_y <- lm(Y ~ X + M + C, data = mydata)
```

### 2. Extract Mediation Structure

Extract path coefficients and covariance matrix:

``` r

med_data <- extract_mediation(
  fit_m,
  model_y = fit_y,
  treatment = "X",
  mediator = "M"
)

# View the extracted structure
print(med_data)
```

### 3. Choose Your Analysis

Once you have a `MediationData` object, you can use any of the ecosystem
packages:

#### Confidence Intervals (RMediation)

``` r

# Distribution of Product method
ci_dop <- ci(med_data, type = "dop")

# Monte Carlo method
ci_mc <- ci(med_data, type = "MC", n.mc = 10000)
```

#### Probabilistic Effect Size (probmed)

``` r

# Compute P_med
pmed_result <- pmed(med_data)
```

#### Sensitivity Analysis (medrobust)

``` r

# Bounds on the natural effects when the treatment is misclassified. medrobust
# works from the raw data, and the mediator and outcome must be binary (0/1).
sim_dm <- simulate_dm_data(
  n = 500,
  true_params = list(beta_AM = 0.405, theta_AY = 0.405, theta_MY = 0.405),
  dm_params = list(sn0 = 0.85, sp0 = 0.85, psi_sn = 1.5, psi_sp = 1.0),
  misclass_type = "exposure",
  seed = 12345
)

bounds <- bound_ne(
  data = sim_dm@observed,
  exposure = "A_star",
  mediator = "M",
  outcome = "Y",
  confounders = "C1",
  misclassified_variable = "exposure",
  sensitivity_region = list(
    sn0_range    = c(0.80, 0.90),
    sp0_range    = c(0.80, 0.90),
    psi_sn_range = c(1.0, 2.0),
    psi_sp_range = c(1.0, 1.0)
  ),
  n_grid = 10
)
```

#### Bootstrap Inference (medfit)

``` r

# Parametric bootstrap of the indirect effect a * b
boot_result <- bootstrap_mediation(
  function(theta) theta[["a"]] * theta[["b"]],
  method = "parametric",
  mediation_data = med_data,
  n_boot = 2000,
  seed = 123
)
```

## Ecosystem Design

The mediationverse follows several design principles:

### Foundation Package

**medfit** serves as the foundation, providing:

- S7 classes (`MediationData`, `SerialMediationData`, `BootstrapResult`)
- Model extraction methods
- Bootstrap infrastructure
- Common utilities

### Specialized Packages

Each package focuses on one methodological contribution:

| Package | Focus | Key Functions |
|----|----|----|
| probmed | Effect sizes | [`pmed()`](https://data-wise.github.io/probmed/reference/pmed.html) |
| RMediation | Confidence intervals | [`ci()`](https://data-wise.github.io/rmediation/reference/ci.html), [`medci()`](https://data-wise.github.io/rmediation/reference/medci.html), [`mbco()`](https://data-wise.github.io/rmediation/reference/mbco.html) |
| medrobust | Sensitivity to misclassification | [`bound_ne()`](https://data-wise.github.io/medrobust/reference/bound_ne.html) |
| medsim | Simulation | [`medsim_run()`](https://data-wise.github.io/medsim/reference/medsim_run.html) |
| missingmed | Missing data | See its [website](https://data-wise.github.io/missingmed/) |

### Type Safety

medfit stores its results in [S7](https://rconsortium.github.io/S7/)
classes, which check their contents when they are created or changed.
Use `@` to read a value:

``` r

S7::S7_inherits(med_data, MediationData)
med_data@a_path
```

## Troubleshooting

**“Could not solve package dependencies” from
[`mediationverse_update()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_update.md).**
mediationverse 0.5.1 and earlier asked for two versions of RMediation at
once. Update mediationverse on its own, restart R, then update the rest:

``` r

mediationverse_update("mediationverse")
# Restart R, then:
mediationverse_update()
```

**“Could not read the r-universe version”.** The update needs a
connection to `data-wise.r-universe.dev`. Nothing was installed, so you
can try again later.

**RMediation “is older than the required 1.12.2”.** Earlier versions
gave a wrong indirect effect, without a warning, when
[`ci_mediation_data()`](https://data-wise.github.io/rmediation/reference/ci_mediation_data.html)
got a model with serial mediators or a treatment-by-mediator
interaction. Update RMediation and rerun such analyses. Results for a
single mediator without an interaction were right.

## Package documentation

- Explore individual package documentation:
  - [medfit](https://data-wise.github.io/medfit/)
  - [probmed](https://data-wise.github.io/probmed/)
  - [RMediation](https://data-wise.github.io/rmediation/)
  - [medrobust](https://data-wise.github.io/medrobust/)
  - [medsim](https://data-wise.github.io/medsim/)
  - [missingmed](https://data-wise.github.io/missingmed/)

## Session Info

``` r

sessionInfo()
```

    R version 4.6.2 (2026-10-29)
    Platform: x86_64-pc-linux-gnu
    Running under: Ubuntu 26.04.1 LTS

    Matrix products: default
    BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3
    LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0

    locale:
     [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8
     [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8
     [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C
    [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C

    time zone: UTC
    tzcode source: system (glibc)

    attached base packages:
    [1] stats     graphics  grDevices utils     datasets  methods   base

    loaded via a namespace (and not attached):
     [1] compiler_4.6.2  fastmap_1.2.0   cli_3.6.6       tools_4.6.2
     [5] htmltools_0.5.9 otel_0.3.0      yaml_2.3.12     rmarkdown_2.33
     [9] knitr_1.53      jsonlite_2.1.0  xfun_0.64       digest_0.6.39
    [13] rlang_1.3.0     evaluate_1.0.5 

**Next step:** run a complete analysis in four calls with [A First
Analysis in Four
Calls](https://Data-Wise.github.io/mediationverse/dev/articles/first-analysis.md).
