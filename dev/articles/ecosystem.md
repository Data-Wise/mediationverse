# The mediationverse Ecosystem

3 minutes · Reference

**TL;DR**

- **medfit** is the shared foundation: it fits models and stores the
  results other packages read.
- The **mediationverse** meta-package loads only `medfit` by default.
- Use the package table below for roles and websites. To choose by
  question, see [Which Package Do I
  Need?](https://Data-Wise.github.io/mediationverse/dev/articles/which-package.md)

## What the ecosystem is

The mediationverse builds outward from a shared foundation — **medfit**
(S7 data classes, model extraction, fitting, and bootstrap inference).
`probmed` and `missingmed` build on it, and `RMediation` reads its
fitted objects. `medrobust` and `medsim` also work on their own.

The **mediationverse** meta-package ties them together with selective
loading:
[`library(mediationverse)`](https://Data-Wise.github.io/mediationverse/)
attaches only `medfit`. Load the others with
[`library()`](https://rdrr.io/r/base/library.html) when you need them,
or all at once with
[`mediationverse_attach_all()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_attach_all.md).

## Packages

| Package | Role | Purpose | Website | CRAN |
|----|----|----|----|----|
| [**mediationverse**](https://data-wise.github.io/mediationverse/) | Umbrella | Meta-package, selective loading | [site](https://data-wise.github.io/mediationverse/) | Not yet |
| [**medfit**](https://data-wise.github.io/medfit/) | Foundation | S7 data classes, model extraction (`lm`/`glm`/`lavaan`), fitting, bootstrap | [site](https://data-wise.github.io/medfit/) | Yes |
| [**probmed**](https://data-wise.github.io/probmed/) | Application | P_med probabilistic effect size | [site](https://data-wise.github.io/probmed/) | Not yet |
| [**RMediation**](https://data-wise.github.io/rmediation/) | Application | Confidence intervals (DOP, Monte Carlo) and MBCO tests | [site](https://data-wise.github.io/rmediation/) | Yes |
| [**medrobust**](https://data-wise.github.io/medrobust/) | Application | Sensitivity bounds when the treatment or mediator is misclassified | [site](https://data-wise.github.io/medrobust/) | Not yet |
| [**medsim**](https://data-wise.github.io/medsim/) | Support | Simulation infrastructure for data-generating scenarios | [site](https://data-wise.github.io/medsim/) | Not yet |
| [**missingmed**](https://data-wise.github.io/missingmed/) | Application | Mediation analysis with multiple imputation and IPW for missing data | [site](https://data-wise.github.io/missingmed/) | Not yet |

## Live status

The [Package Status
Dashboard](https://github.com/data-wise/mediationverse/blob/main/STATUS.md)
shows each package’s current version, CRAN status and checks. To see
what you have installed, run
[`mediationverse_sitrep()`](https://Data-Wise.github.io/mediationverse/dev/reference/mediationverse_sitrep.md).

## Roadmap & planning

Direction, phases, and active cross-package tasks live in the
[mediation-planning
hub](https://github.com/data-wise/mediation-planning) and the
[Development
Roadmap](https://Data-Wise.github.io/mediationverse/dev/articles/roadmap.md)
article.

## Get involved

- [Contributing
  Guide](https://Data-Wise.github.io/mediationverse/dev/articles/contributing.md)
- [Report an issue](https://github.com/data-wise/mediationverse/issues)
- [Request a
  feature](https://github.com/data-wise/mediationverse/issues/new)

**Next step:** run [A First Analysis in Four
Calls](https://Data-Wise.github.io/mediationverse/dev/articles/first-analysis.md).
