# mediationverse

<div class="home-hero">

**One install for mediation analysis in R**

Fit a model with medfit, then pass the same fitted object to the package that answers your next question.

<div class="hero-links">

- [Run a first analysis](articles/first-analysis.html)
- [Install](#install)
- [All functions](reference/index.html)

</div>

</div>

## Start here in 60 seconds

This uses `mediation_demo`, a dataset that comes with medfit.

```r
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

<div class="result-panel" role="group" aria-label="Results for the indirect effect">

- Indirect effect **0.333**
- 95% interval **0.21 to 0.47**
- P_med **0.58**

</div>

The treatment raises the outcome by 0.333 through the mediator. P_med is the probability that the outcome is higher with the mediator at its treated level than at its control level, counting ties as half; 0.5 is neutral. These effects are causal only under the usual [assumptions](articles/first-analysis.html#where-to-go-next).

## Install

```r
install.packages(
  c("mediationverse", "RMediation", "probmed"),
  repos = c(
    "https://data-wise.r-universe.dev",
    "https://cloud.r-project.org"
  )
)
```

medfit comes with mediationverse. For the other packages, a fixed release or the development version, see [Installation](articles/getting-started.html#installation).

Then check your setup:

```r
mediationverse_sitrep()
```

## Pick your package

<div class="model-grid">

- [**medfit**](https://data-wise.github.io/medfit/) fit models and extract paths; bootstrap intervals
- [**RMediation**](https://data-wise.github.io/rmediation/) intervals for indirect effects, and MBCO tests
- [**probmed**](https://data-wise.github.io/probmed/) P_med, a probability effect size
- [**missingmed**](https://data-wise.github.io/missingmed/) missing data: multiple imputation and weighting
- [**medrobust**](https://data-wise.github.io/medrobust/) bounds when the treatment or mediator is misclassified
- [**medsim**](https://data-wise.github.io/medsim/) simulation studies

</div>

Not sure? [Which package do I need?](articles/which-package.html) starts from your question.

`library(mediationverse)` attaches medfit only. Load the others with `library()`, or all at once with `mediationverse_attach_all()`.

## When something fails

- `mediationverse_sitrep(checks = TRUE)` finds old versions, missing packages and function conflicts.
- `mediationverse_sitrep(contracts = TRUE)` tests that the installed packages work together.
- `mediationverse_update(only_outdated = TRUE, dry_run = TRUE)` previews which packages would be updated.

- "Could not solve package dependencies" from `mediationverse_update()` is a [known problem in 0.5.1](articles/getting-started.html#troubleshooting).

Still stuck? [Report an issue](https://github.com/Data-Wise/mediationverse/issues).

## Go further

[Getting started](articles/getting-started.html) | [Complete workflow](articles/mediationverse-workflow.html) | [Ecosystem](articles/ecosystem.html) | [Package status](STATUS.html) | [Release notes](news/index.html)
