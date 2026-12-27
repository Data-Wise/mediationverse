# mediationverse

**One install for mediation analysis in R**

Fit a model with medfit, then pass the same fitted object to the package
that answers your next question.

- [Run a first
  analysis](https://Data-Wise.github.io/mediationverse/dev/articles/first-analysis.md)
- [Install](#install)
- [All
  functions](https://Data-Wise.github.io/mediationverse/dev/reference/index.md)

## Start here in 60 seconds

This uses `mediation_demo`, a dataset that comes with medfit.

``` r

library(mediationverse)  # attaches medfit

fit <- med(
  data = mediation_demo,
  treatment = "treatment",
  mediator = "mediator1",
  outcome = "outcome",
  covariates = c("covariate1",
                 "covariate2")
)

RMediation::ci_mediation_data(fit)
set.seed(42)
probmed::pmed(fit)
```

- Indirect effect **0.333**
- 95% interval **0.21 to 0.47**
- P_med **0.58**

The treatment raises the outcome by 0.333 through the mediator. P_med is
the probability that the outcome is higher with the mediator at its
treated level than at its control level, counting ties as half; 0.5 is
neutral. These effects are causal only under the usual
[assumptions](https://Data-Wise.github.io/mediationverse/dev/articles/first-analysis.html#where-to-go-next).

## Install

``` r

install.packages(
  c("mediationverse", "RMediation", "probmed"),
  repos = c(
    "https://data-wise.r-universe.dev",
    "https://cloud.r-project.org"
  )
)
```

medfit comes with mediationverse. For the other packages, a fixed
release or the development version, see
[Installation](https://Data-Wise.github.io/mediationverse/dev/articles/getting-started.html#installation).

Then check your setup:

``` r

mediationverse_sitrep()
```

## Pick your package

- [**medfit**](https://data-wise.github.io/medfit/) fit models and
  extract paths; bootstrap intervals
- [**RMediation**](https://data-wise.github.io/rmediation/) intervals
  for indirect effects, and MBCO tests
- [**probmed**](https://data-wise.github.io/probmed/) P_med, a
  probability effect size
- [**missingmed**](https://data-wise.github.io/missingmed/) missing
  data: multiple imputation and weighting
- [**medrobust**](https://data-wise.github.io/medrobust/) bounds when
  the treatment or mediator is misclassified
- [**medsim**](https://data-wise.github.io/medsim/) simulation studies

Not sure? [Which package do I
need?](https://Data-Wise.github.io/mediationverse/dev/articles/which-package.md)
starts from your question.

[`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/)
attaches medfit only. Load the others with
[`library()`](https://rdrr.io/r/base/library.html), or all at once with
[`mediationverse_attach_all()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_attach_all.md).

## When something fails

- `mediationverse_sitrep(checks = TRUE)` finds old versions, missing
  packages and function conflicts.

- `mediationverse_sitrep(contracts = TRUE)` tests that the installed
  packages work together.

- `mediationverse_update(only_outdated = TRUE, dry_run = TRUE)` previews
  which packages would be updated.

- “Could not solve package dependencies” from
  [`mediationverse_update()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_update.md)
  is a [known problem in
  0.5.1](https://Data-Wise.github.io/mediationverse/dev/articles/getting-started.html#troubleshooting).

Still stuck? [Report an
issue](https://github.com/Data-Wise/mediationverse/issues).

## Go further

[Getting
started](https://Data-Wise.github.io/mediationverse/dev/articles/getting-started.md)
\| [Complete
workflow](https://Data-Wise.github.io/mediationverse/dev/articles/mediationverse-workflow.md)
\|
[Ecosystem](https://Data-Wise.github.io/mediationverse/dev/articles/ecosystem.md)
\| [Package
status](https://Data-Wise.github.io/mediationverse/dev/STATUS.md) \|
[Release
notes](https://Data-Wise.github.io/mediationverse/dev/news/index.md)
