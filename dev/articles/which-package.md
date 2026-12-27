# Which Package Do I Need?

4 minutes · Beginner · Find your question, copy the example

**TL;DR**

- Start with **medfit**. It comes with mediationverse and fits the
  model.
- Add **RMediation** for an interval or a test, and **probmed** for an
  effect size.
- Use **missingmed**, **medrobust** or **medsim** only if your problem
  calls for it.

## Find your question

| I want to… | Use |
|----|----|
| Fit a mediation model | [medfit](#fit-a-model) |
| Use an [`lm()`](https://rdrr.io/r/stats/lm.html), [`glm()`](https://rdrr.io/r/stats/glm.html) or lavaan model I already have | [medfit](#use-a-model-you-already-have) |
| Get a confidence interval for the indirect effect | [RMediation](#get-a-confidence-interval) |
| Test whether the indirect effect is zero | [RMediation](#get-a-confidence-interval) |
| Report an effect size on a probability scale | [probmed](#report-an-effect-size) |
| Handle missing data | [missingmed](#handle-missing-data) |
| Allow for a misclassified treatment or mediator | [medrobust](#allow-for-misclassification) |
| Check a method, or plan a sample size, by simulation | [medsim](#run-a-simulation-study) |

Most analyses need only the first three packages. To install one, see
[Getting
Started](https://Data-Wise.github.io/mediationverse/dev/articles/getting-started.md).

## Fit a model

[`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/)
attaches medfit. This example uses `mediation_demo`, a dataset that
comes with medfit; the sections on intervals and effect sizes reuse
`fit`.

``` r

library(mediationverse)

fit <- med(
  data = mediation_demo,
  treatment = "treatment",
  mediator = "mediator1",
  outcome = "outcome",
  covariates = c("covariate1", "covariate2")
)
fit
```

medfit also has a bootstrap, `bootstrap_mediation()`, so you can get an
interval without another package.

### Use a model you already have

Give
[`extract_mediation()`](https://data-wise.github.io/medfit/reference/extract_mediation.html)
the fitted mediator and outcome models:

``` r

fit_m <- lm(mediator1 ~ treatment + covariate1 + covariate2, data = mediation_demo)
fit_y <- lm(outcome ~ mediator1 + treatment + covariate1 + covariate2, data = mediation_demo)

extract_mediation(fit_m, model_y = fit_y, treatment = "treatment", mediator = "mediator1")
```

## Get a confidence interval

An indirect effect is a product of two coefficients, so its sampling
distribution is usually not normal. RMediation allows for that:

``` r

RMediation::ci(fit)
```

To test whether the indirect effect is zero, RMediation has
[`mbco()`](https://data-wise.github.io/rmediation/reference/mbco.html),
which compares models with and without that constraint. See the
[RMediation website](https://data-wise.github.io/rmediation/).

## Report an effect size

P_(med) is the probability that the outcome is higher with the mediator
at its treated level than at its control level, counting ties as half.
0.5 is neutral. It is an effect size, not a test and not the probability
that mediation exists.

``` r

set.seed(42)
probmed::pmed(fit)
```

## Handle missing data

missingmed works with datasets you have imputed with the mice package,
or uses inverse probability weighting. Its main methods assume the data
are missing at random given what you observed. See the [missingmed
website](https://data-wise.github.io/missingmed/) for a worked example.

## Allow for misclassification

Use medrobust when the treatment or the mediator is recorded with error,
for example from recall. You give a plausible range for the error, and
it returns bounds on the natural direct and indirect effects instead of
one estimate. It works from the raw data, not from `fit`, and the
mediator and outcome must be binary (0/1).

``` r

library(medrobust)

# Simulated data: A_star is the treatment as recorded, with errors
sim_dm <- simulate_dm_data(
  n = 500,
  true_params = list(beta_AM = 0.405, theta_AY = 0.405, theta_MY = 0.405),
  dm_params = list(sn0 = 0.85, sp0 = 0.85, psi_sn = 1.5, psi_sp = 1.0),
  misclass_type = "exposure",
  seed = 12345
)

bound_ne(
  data = sim_dm@observed,
  exposure = "A_star",
  mediator = "M",
  outcome = "Y",
  confounders = "C1",
  misclassified_variable = "exposure",
  sensitivity_region = list(
    sn0_range    = c(0.80, 0.90),  # sensitivity
    sp0_range    = c(0.80, 0.90),  # specificity
    psi_sn_range = c(1.0, 2.0),    # how sensitivity may differ by outcome
    psi_sp_range = c(1.0, 1.0)     # specificity does not differ
  ),
  n_grid = 10
)
```

## Run a simulation study

Use medsim to check how a method behaves when you know the true effect.
You supply a function that makes data and a function that analyzes it.
This one asks how often a 95% interval covers a true indirect effect of
0.09:

``` r

library(medsim)

scenario <- medsim_scenario(
  name = "Small indirect effect",
  data_generator = function(n = 200) {
    X <- rbinom(n, 1, 0.5)
    M <- 0.3 * X + rnorm(n)
    data.frame(X = X, M = M, Y = 0.3 * M + rnorm(n))
  }
)

indirect_ci <- function(data, params) {
  result <- RMediation::ci(med(data, "X", "M", "Y"))
  list(
    indirect = result$Estimate,
    indirect_ci_lower = result$CI[1],
    indirect_ci_upper = result$CI[2]
  )
}

sim <- medsim_run(
  indirect_ci,
  scenarios = list(scenario),
  config = medsim_config("test", n_replications = 20, output_dir = tempfile("medsim")),
  compute_truth = function(data, params) list(indirect = 0.09),
  parallel = FALSE
)
medsim_analyze_coverage(sim)
```

Twenty replications only show that the code works; use a thousand or
more for a real study. medsim saves its results as files, so set
`output_dir` to a folder you want to keep.

## What these packages do not do

- **They do not make an effect causal.** That needs no unmeasured
  confounding of the treatment-mediator, treatment-outcome and
  mediator-outcome relationships, no mediator-outcome confounder
  affected by the treatment, positivity and consistency. No package can
  check all of these from your data.
- **medrobust does not address unmeasured confounding**, only
  misclassification. For two-level models, RMediation has a sensitivity
  analysis for an [omitted
  confounder](https://data-wise.github.io/rmediation/articles/omitted-confounder-sensitivity.html).
- **mediationverse fits nothing itself.** It installs medfit, and helps
  you add the others and keep them working together.

For each package’s website and CRAN status, see the
[Ecosystem](https://Data-Wise.github.io/mediationverse/dev/articles/ecosystem.md)
article.

**Next step:** run [A First Analysis in Four
Calls](https://Data-Wise.github.io/mediationverse/dev/articles/first-analysis.md).
