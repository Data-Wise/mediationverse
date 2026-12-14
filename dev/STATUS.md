# Mediationverse Ecosystem Status

A quick overview of package maturity, releases, builds, and test
coverage.

For development progress and blockers, see each package’s `.STATUS`
file. For ecosystem planning, see
[mediation-planning](https://github.com/Data-Wise/mediation-planning).

## Package status

| Package | Lifecycle | CRAN | R-universe |
|----|----|----|----|
| [medfit](https://github.com/Data-Wise/medfit) | [![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable) | [![CRAN](https://www.r-pkg.org/badges/version/medfit)](https://CRAN.R-project.org/package=medfit) [![Checks](https://badges.cranchecks.info/worst/medfit.svg)](https://cran.r-project.org/web/checks/check_results_medfit.html) | [![R-universe](https://data-wise.r-universe.dev/badges/medfit)](https://data-wise.r-universe.dev/medfit) |
| [mediationverse](https://github.com/Data-Wise/mediationverse) [![Repo Status](https://www.repostatus.org/badges/latest/wip.svg)](https://www.repostatus.org/#wip) | [![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental) | — | [![R-universe](https://data-wise.r-universe.dev/badges/mediationverse)](https://data-wise.r-universe.dev/mediationverse) |
| [probmed](https://github.com/Data-Wise/probmed) [![Repo Status](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active) | [![pmed() core: stable](https://img.shields.io/badge/pmed()%20core-stable-brightgreen.svg)](https://data-wise.github.io/probmed/articles/technical-note-validation.html) [![modern estimands: experimental](https://img.shields.io/badge/modern%20estimands-experimental-orange.svg)](https://data-wise.github.io/probmed/articles/modern-estimands.html#verification-status) | — | [![R-universe](https://data-wise.r-universe.dev/badges/probmed)](https://data-wise.r-universe.dev/probmed) |
| [RMediation](https://github.com/Data-Wise/rmediation) | [![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable) | [![CRAN](https://www.r-pkg.org/badges/version/RMediation)](https://CRAN.R-project.org/package=RMediation) [![Checks](https://badges.cranchecks.info/worst/RMediation.svg)](https://cran.r-project.org/web/checks/check_results_RMediation.html) | [![R-universe](https://data-wise.r-universe.dev/badges/RMediation)](https://data-wise.r-universe.dev/RMediation) |
| [medrobust](https://github.com/Data-Wise/medrobust) [![Repo Status](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active) | [![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable) | — | [![R-universe](https://data-wise.r-universe.dev/badges/medrobust)](https://data-wise.r-universe.dev/medrobust) |
| [medsim](https://github.com/Data-Wise/medsim) [![Repo Status](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active) | [![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable) | — | [![R-universe](https://data-wise.r-universe.dev/badges/medsim)](https://data-wise.r-universe.dev/medsim) |
| [missingmed](https://github.com/Data-Wise/missingmed) | [![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental) | — | [![R-universe](https://data-wise.r-universe.dev/badges/missingmed)](https://data-wise.r-universe.dev/missingmed) |

## Development

| Package | main | dev | Coverage |
|----|----|----|----|
| [medfit](https://github.com/Data-Wise/medfit) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/medfit/R-CMD-check.yaml?branch=main&event=push)](https://github.com/Data-Wise/medfit/actions/workflows/R-CMD-check.yaml?query=branch%3Amain) | Manual only | [![Coverage](https://codecov.io/gh/Data-Wise/medfit/branch/main/graph/badge.svg)](https://app.codecov.io/gh/Data-Wise/medfit) |
| [mediationverse](https://github.com/Data-Wise/mediationverse) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/mediationverse/R-CMD-check.yaml?branch=main&event=push)](https://github.com/Data-Wise/mediationverse/actions/workflows/R-CMD-check.yaml?query=branch%3Amain) | [![dev](https://img.shields.io/github/actions/workflow/status/Data-Wise/mediationverse/R-CMD-check.yaml?branch=dev&event=push)](https://github.com/Data-Wise/mediationverse/actions/workflows/R-CMD-check.yaml?query=branch%3Adev) | — |
| [probmed](https://github.com/Data-Wise/probmed) | PR/manual | Manual only | — |
| [RMediation](https://github.com/Data-Wise/rmediation) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/rmediation/R-CMD-check.yaml?branch=main&event=push)](https://github.com/Data-Wise/rmediation/actions/workflows/R-CMD-check.yaml?query=branch%3Amain) | Manual only | [![Coverage](https://codecov.io/gh/Data-Wise/rmediation/branch/main/graph/badge.svg)](https://app.codecov.io/gh/Data-Wise/rmediation) |
| [medrobust](https://github.com/Data-Wise/medrobust) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/medrobust/R-CMD-check.yaml?branch=main&event=push)](https://github.com/Data-Wise/medrobust/actions/workflows/R-CMD-check.yaml?query=branch%3Amain) | [![dev](https://img.shields.io/github/actions/workflow/status/Data-Wise/medrobust/R-CMD-check.yaml?branch=dev&event=push)](https://github.com/Data-Wise/medrobust/actions/workflows/R-CMD-check.yaml?query=branch%3Adev) | — |
| [medsim](https://github.com/Data-Wise/medsim) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/medsim/R-CMD-check.yaml?branch=main&event=push)](https://github.com/Data-Wise/medsim/actions/workflows/R-CMD-check.yaml?query=branch%3Amain) | [![dev](https://img.shields.io/github/actions/workflow/status/Data-Wise/medsim/R-CMD-check.yaml?branch=dev&event=push)](https://github.com/Data-Wise/medsim/actions/workflows/R-CMD-check.yaml?query=branch%3Adev) | [![Coverage](https://codecov.io/gh/Data-Wise/medsim/branch/main/graph/badge.svg)](https://app.codecov.io/gh/Data-Wise/medsim) |
| [missingmed](https://github.com/Data-Wise/missingmed) | [![main](https://img.shields.io/github/actions/workflow/status/Data-Wise/missingmed/check.yml?branch=main&event=push)](https://github.com/Data-Wise/missingmed/actions/workflows/check.yml?query=branch%3Amain) | [![dev](https://img.shields.io/github/actions/workflow/status/Data-Wise/missingmed/check.yml?branch=dev&event=push)](https://github.com/Data-Wise/missingmed/actions/workflows/check.yml?query=branch%3Adev) | — |

## How to read the dashboard

| Column     | Meaning                                    |
|------------|--------------------------------------------|
| Lifecycle  | Package or component maturity              |
| CRAN       | Published version and CRAN check results   |
| R-universe | Available development version              |
| main / dev | Branch-specific automated checks           |
| Coverage   | Codecov coverage for the production branch |

- **PR/manual** — Checks run on eligible pull requests or by request.
- **Manual only** — Checks run by request.
- **—** — No eligible badge.
- **Site build** — Website build history.
- **R-hub history** — Previous manual platform checks.

Badges can lag behind recent changes. Check the linked results before
making release decisions.

## Quick Links

### Package Websites

- [medfit](https://data-wise.github.io/medfit/)
- [probmed](https://data-wise.github.io/probmed/)
- [RMediation](https://data-wise.github.io/rmediation/)
- [medrobust](https://data-wise.github.io/medrobust/)
- [medsim](https://data-wise.github.io/medsim/)
- [missingmed](https://data-wise.github.io/missingmed/)
- [mediationverse](https://data-wise.github.io/mediationverse/)

### GitHub Actions

- [medfit workflows](https://github.com/data-wise/medfit/actions) ·
  [Site
  build](https://github.com/Data-Wise/medfit/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/medfit/actions/workflows/rhub.yaml)
- [probmed workflows](https://github.com/data-wise/probmed/actions) ·
  [Site
  build](https://github.com/Data-Wise/probmed/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/probmed/actions/workflows/rhub.yaml)
- [RMediation
  workflows](https://github.com/data-wise/rmediation/actions) · [Site
  build](https://github.com/Data-Wise/rmediation/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/rmediation/actions/workflows/rhub.yaml)
- [medrobust workflows](https://github.com/data-wise/medrobust/actions)
  · [Site
  build](https://github.com/Data-Wise/medrobust/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/medrobust/actions/workflows/rhub.yaml)
- [medsim workflows](https://github.com/data-wise/medsim/actions) ·
  [Site
  build](https://github.com/Data-Wise/medsim/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/medsim/actions/workflows/rhub.yaml)
- [missingmed
  workflows](https://github.com/data-wise/missingmed/actions) · [Site
  build](https://github.com/Data-Wise/missingmed/actions/workflows/pkgdown.yaml)
- [mediationverse
  workflows](https://github.com/data-wise/mediationverse/actions) ·
  [Site
  build](https://github.com/Data-Wise/mediationverse/actions/workflows/pkgdown.yaml)
  · [R-hub
  history](https://github.com/Data-Wise/mediationverse/actions/workflows/rhub.yaml)

## Maintaining the dashboard

Run these commands in Claude Code from the ecosystem root. The three
`/rforge:badges` commands require an unreleased version of rforge and
are unavailable in v2.28.0.

| Command                       | Purpose                          |
|-------------------------------|----------------------------------|
| `/rforge:badges --eco`        | Audit all packages offline       |
| `/rforge:badges --eco --live` | Verify current external evidence |
| `/rforge:badges --eco --sync` | Preview dashboard changes        |
| `/rforge:status`              | Review development progress      |
| `/rforge:release`             | Plan CRAN submission order       |

Review the preview before applying changes. Keep manual notes outside
the generated tables.

For release preparation, run `/rforge:r:cran-prep` from the individual
package directory. CRAN submission requires separate maintainer
approval.

## Contact

**Maintainer:** Davood Tofighi (<dtofighi@gmail.com>)  
**ORCID:** [0000-0001-8523-7776](https://orcid.org/0000-0001-8523-7776)
