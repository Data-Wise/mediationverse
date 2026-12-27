# Complete Mediation Analysis Workflow

**TL;DR**

- Simulated data goes through seven steps: simulate, fit, extract,
  confidence intervals, effect size, sensitivity, bootstrap.
- Each step uses the package built for it (`medfit`, `RMediation`,
  `probmed`, `medrobust`).
- The true indirect effect is 0.20, so you can check the intervals
  against the truth.

25 minutes · Intermediate · 7 steps

## Overview

This vignette demonstrates a complete mediation analysis workflow using
all packages in the mediationverse ecosystem. We will:

1.  Simulate data with known ground truth
2.  Fit mediation models
3.  Extract mediation structure
4.  Compute confidence intervals
5.  Calculate effect sizes
6.  Perform sensitivity analysis
7.  Bootstrap inference

## Setup

The mediationverse uses **selective loading**: only `medfit`
(foundation) is loaded by default. We’ll load additional packages as
needed throughout the workflow.

``` r

# Load foundation package
library(mediationverse)  # Loads medfit automatically

# Load packages for this workflow
library(medsim)       # For data simulation
library(probmed)      # For P_med effect size
library(RMediation)   # For confidence intervals
library(medrobust)    # For sensitivity analysis

# Set seed for reproducibility
set.seed(2025)
```

## Step 1: Simulate Data

Using `medsim` (already loaded), we generate data with known population
parameters:

``` r

# Population parameters
a_true <- 0.5 # X -> M effect
b_true <- 0.4 # M -> Y effect
c_prime_true <- 0.2 # X -> Y direct effect

# True indirect effect
indirect_true <- a_true * b_true
cat("True indirect effect:", indirect_true, "\n")

# Define a data-generating scenario with medsim, then draw one dataset.
# medsim_scenario() wraps a data_generator(n) returning columns X, M, Y.
scenario <- medsim_scenario(
  name = "Workflow demo",
  description = "Single mediator, a = 0.5, b = 0.4, c' = 0.2",
  data_generator = function(n = 200) {
    X <- rnorm(n)
    M <- a_true * X + rnorm(n, sd = 1)
    Y <- b_true * M + c_prime_true * X + rnorm(n, sd = 1)
    data.frame(X = X, M = M, Y = Y)
  },
  params = list(a = a_true, b = b_true, indirect = indirect_true)
)

# Generate one dataset from the scenario
sim_data <- scenario$data_generator(n = 200)

head(sim_data)
```

## Step 2: Fit Mediation Models

Fit the mediator and outcome models using standard regression:

``` r

# Mediator model: M ~ X
fit_m <- lm(M ~ X, data = sim_data)

# Outcome model: Y ~ X + M
fit_y <- lm(Y ~ X + M, data = sim_data)

# View summaries
summary(fit_m)
summary(fit_y)
```

## Step 3: Extract Mediation Structure

Using `medfit`, extract the mediation paths into a standardized object:

``` r

med_data <- extract_mediation(
  fit_m,
  model_y = fit_y,
  treatment = "X",
  mediator = "M"
)

# View the extracted structure
print(med_data)

# Access individual paths
cat("Estimated a path:", med_data@a_path, "\n")
cat("Estimated b path:", med_data@b_path, "\n")
cat("Estimated c' path:", med_data@c_prime, "\n")
cat("Estimated indirect effect:", med_data@a_path * med_data@b_path, "\n")
```

## Step 4: Confidence Intervals (RMediation)

Use `RMediation` (already loaded) to compute confidence intervals for
the indirect effect:

### Distribution of Product Method

Uses the exact distribution of `a * b` when both estimates are normal,
so the interval can be asymmetric:

``` r

ci_dop <- ci(med_data, type = "dop", level = 0.95)
print(ci_dop)
```

### Monte Carlo Method

Draws `a` and `b` from their estimated normal sampling distribution and
takes quantiles of the product. It should agree closely with the first
method:

``` r

ci_mc <- ci(med_data, type = "MC", n.mc = 10000, level = 0.95)
print(ci_mc)
```

### Compare Methods

``` r

# Create comparison table
ci_comparison <- data.frame(
  Method = c("DOP", "Monte Carlo"),
  Lower = c(ci_dop$CI[1], ci_mc$CI[1]),
  Upper = c(ci_dop$CI[2], ci_mc$CI[2]),
  Width = c(diff(ci_dop$CI), diff(ci_mc$CI))
)

print(ci_comparison)
```

## Step 5: Probabilistic Effect Size (probmed)

Compute P_med (using `probmed` already loaded), the probability that the
outcome is higher with the mediator at its treated level than at its
control level, counting ties as half:

``` r

pmed_result <- pmed(med_data)
print(pmed_result)

# P_med interpretation:
# - 0.5 = neutral: higher and lower outcomes balance
# - > 0.5 = the mediator shift tends to raise the outcome
# - < 0.5 = the mediator shift tends to lower the outcome
# It measures the size of the effect, not the strength of the evidence:
# read it with its confidence interval.
```

## Step 6: Sensitivity Analysis (medrobust)

Ask how the effects change if the treatment was recorded with error
(using `medrobust`, already loaded). This step uses its own simulated
dataset, because `medrobust` needs a binary mediator and outcome. It
does not address unmeasured confounding:

``` r

# medrobust derives partial-identification bounds for the natural effects when a
# variable is subject to differential misclassification. It needs the raw data,
# the (mis)measured variable, and a sensitivity region of sensitivity/specificity
# ranges. Here we generate a dataset with a misclassified exposure for illustration.
sim_dm <- simulate_dm_data(
  n = 500,
  true_params = list(beta_AM = 0.405, theta_AY = 0.405, theta_MY = 0.405),
  dm_params = list(sn0 = 0.85, sp0 = 0.85, psi_sn = 1.5, psi_sp = 1.0),
  misclass_type = "exposure",
  seed = 12345
)

# Compute sensitivity bounds over the misclassification region
sens_bounds <- bound_ne(
  data = sim_dm@observed,
  exposure = "A_star",
  mediator = "M",
  outcome = "Y",
  confounders = "C1",
  misclassified_variable = "exposure",
  sensitivity_region = list(
    sn0_range = c(0.80, 0.90),
    sp0_range = c(0.80, 0.90),
    psi_sn_range = c(1.0, 2.0),
    psi_sp_range = c(1.0, 1.0)
  ),
  n_grid = 10
)

print(sens_bounds)

# Falsification test: which regions of the sensitivity space are ruled out by
# the data. falsification_summary() consumes the bounds object from bound_ne().
falsification <- falsification_summary(sens_bounds)
print(falsification)
```

## Step 7: Bootstrap Inference (medfit)

Perform bootstrap inference for the indirect effect:

``` r

# Parametric bootstrap of the indirect effect a * b
boot_result <- bootstrap_mediation(
  function(theta) theta[["a"]] * theta[["b"]],
  method = "parametric",
  mediation_data = med_data,
  n_boot = 2000,
  seed = 123
)

print(boot_result)

# Access bootstrap distribution
hist(boot_result@boot_estimates,
  main = "Bootstrap Distribution of Indirect Effect",
  xlab = "Indirect Effect (a * b)",
  col = "steelblue",
  border = "white"
)
abline(v = indirect_true, col = "red", lwd = 2, lty = 2)
abline(v = boot_result@estimate, col = "blue", lwd = 2)
legend("topright",
  legend = c("True value", "Estimate"),
  col = c("red", "blue"),
  lwd = 2,
  lty = c(2, 1)
)
```

## Complete Results Summary

``` r

# Compile all results
results <- list(
  # Point estimates
  estimates = list(
    a = med_data@a_path,
    b = med_data@b_path,
    indirect = med_data@a_path * med_data@b_path,
    direct = med_data@c_prime
  ),

  # Confidence intervals
  ci_dop = ci_dop$CI,
  ci_mc = ci_mc$CI,
  ci_boot = c(boot_result@ci_lower, boot_result@ci_upper),

  # Effect size
  pmed = pmed_result@estimate,

  # Sensitivity
  sensitivity = sens_bounds
)

# Pretty print
cat("=== Mediation Analysis Results ===\n\n")
cat("Point Estimates:\n")
cat("  a path (X -> M):", round(results$estimates$a, 3), "\n")
cat("  b path (M -> Y):", round(results$estimates$b, 3), "\n")
cat("  c' path (X -> Y):", round(results$estimates$direct, 3), "\n")
cat("  Indirect effect:", round(results$estimates$indirect, 3), "\n\n")

cat("95% Confidence Intervals for Indirect Effect:\n")
cat("  DOP:", round(results$ci_dop, 3), "\n")
cat("  Monte Carlo:", round(results$ci_mc, 3), "\n")
cat("  Bootstrap:", round(results$ci_boot, 3), "\n\n")

cat("Effect Size:\n")
cat("  P_med:", round(results$pmed, 3), "\n\n")
```

## Interpretation

Based on our analysis:

1.  **Point Estimate**: The indirect effect estimate should be close to
    the true value of 0.20.

2.  **Confidence Intervals**: The three methods should give similar
    intervals here. All three start from the same fitted models, so
    agreement does not check the model itself.

3.  **Effect Size**: P_med above 0.5 means the mediator shift tends to
    raise the outcome. A real effect can still have a P_med close to
    0.5.

4.  **Sensitivity**: The bounds show the range of effects consistent
    with the assumed misclassification rates. An odds ratio of 1 means
    no effect, so check whether the bounds include 1.

These effects are causal only if there is no unmeasured confounding of
the treatment, mediator and outcome, every combination of treatment and
mediator is possible, and the treatment is well defined.

## Using SEM with lavaan

The mediationverse also supports structural equation models:

``` r

library(lavaan)

# Specify mediation model
model <- "
  # Regressions
  M ~ a*X
  Y ~ b*M + c*X

  # Indirect effect
  indirect := a*b
"

# Fit model
fit_lavaan <- sem(model, data = sim_data)

# Extract mediation structure
med_data_lavaan <- extract_mediation(
  fit_lavaan,
  treatment = "X",
  mediator = "M"
)

# Use same analysis pipeline
ci_lavaan <- ci(med_data_lavaan, type = "dop")
print(ci_lavaan)
```

## Session Information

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

## References

- MacKinnon, D. P. (2008). Introduction to Statistical Mediation
  Analysis. New York: Lawrence Erlbaum.

- Tofighi, D., & MacKinnon, D. P. (2011). RMediation: An R package for
  mediation analysis confidence intervals. Behavior Research Methods,
  43, 692-700.

- VanderWeele, T. J. (2015). Explanation in Causal Inference: Methods
  for Mediation and Interaction. Oxford University Press.

**Next step:** see how the packages fit together in the [Ecosystem
Overview](https://Data-Wise.github.io/mediationverse/dev/articles/ecosystem.md).
