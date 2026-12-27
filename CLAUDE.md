# mediationverse

mediationverse is a **meta-package**, like tidyverse. It installs, attaches and checks a family of R packages for
mediation analysis. It fits no models and defines no classes of its own.

| Need | Where it lives |
|---|---|
| Fit a model, extract paths, bootstrap, S7 classes (`MediationData`, ...) | `medfit` (entry point: `medfit::med()`) |
| Confidence intervals, MBCO tests | `RMediation` |
| P_med effect size | `probmed` |
| Bounds when the treatment or mediator is misclassified | `medrobust` |
| Simulation studies | `medsim` |
| Missing data | `missingmed` |

Do not add a `mediate()` function, an estimator or an S7 class here. That work belongs in one of the packages above, and
those are separate repositories: ask before changing them. See `planning/DESIGN-mediate-pipeline-2026-11-17.md`.

## What is in R/

| File | Role |
|---|---|
| `registry.R` | **Single source of truth** for members, repositories, install sources and minimum versions |
| `zzz.R`, `attach.R`, `attach-all.R` | Startup banner, selective loading, `mediationverse_attach_all()` |
| `sitrep.R`, `checks.R` | `mediationverse_sitrep()` and its `checks`, `updates` and `contracts` options |
| `latest.R`, `provenance.R` | Newest available version; where an installed copy came from |
| `update.R`, `packages.R`, `conflicts.R`, `news.R`, `citations.R` | One exported helper each |

## Rules specific to this package

- **Selective loading.** `library(mediationverse)` attaches `medfit` only. `medfit` and `cli` are in `Imports`. The other
  members are optional and may be missing, so never assume one is installed. (`missingmed` is a core member but is not
  in `Suggests` or `Remotes`.)
- **Read members from the registry.** Use `mv_core_packages()`, `mv_repos()` and `mv_source()`. Do not write a new
  hardcoded list of packages.
- **No network by default.** Only `mediationverse_sitrep(updates = TRUE)` and `mediationverse_update()` may go online,
  and never at load time. Version lookups fail soft: they return `NA`, never an error. `mediationverse_update()` then stops
  before it installs anything.
- **Install from r-universe.** The install command, the update function and every hint (`mv_install_code()`) use the Data-Wise
  r-universe. Never suggest plain `install.packages("RMediation")`: CRAN's version is below the minimum.
- **Never downgrade.** `mediationverse_update()` keeps a member that is newer than the r-universe version.
- **Leave the user's session alone.** Restore options with `on.exit()`, and wrap code that draws random numbers in
  `preserve_rng()`.
- **Absent is not broken.** `pkg_state()` returns `"ok"`, `"broken"` (installed but will not load) or `"absent"`. Handle
  all three.
- **Printing** uses `cli` when it is available and has a plain-text fallback. Keep both in step.
- **Classes are S3** (for example `print.mediationverse_packages()`). There is no S7 here.

### Adding or changing a member package

Start with `mv_registry()`, then update: `Suggests` and `Remotes` in `DESCRIPTION`, the hints in `R/zzz.R`,
`tests/testthat/test-registry.R`, `README.md`, `pkgdown/index.md`, `vignettes/ecosystem.qmd` and
`_pkgdown.yml`. `STATUS.md` tables between the `rforge:badges` markers are generated; do not edit them by hand.

## Commands

```bash
Rscript -e 'devtools::test()'                       # all tests
Rscript -e 'devtools::test(filter = "sitrep")'      # one file
Rscript -e 'devtools::document()'                   # after editing roxygen comments
scripts/check-local.sh                              # quick tests plus R CMD check
Rscript scripts/check-article-code.R                # run the README and article examples
Rscript scripts/check-install.R                     # same install command everywhere, and it resolves (needs network)
```

`check-article-code.R` runs against the **installed** mediationverse, so install your changes first. A local
`pkgdown::build_site()` publishes this file as a page; CI removes it first.

## Tests

- testthat 3, one file per topic, next to the function it covers.
- Tests must pass offline and with any optional member missing. Mock the small helpers with `local_mocked_bindings()`:
  `pkg_installed()`, `pkg_on_disk()`, `pkg_version()`, `pkg_provenance()`, `pkg_latest()`, `read_remote()`.
- Cover the installed, absent, broken and outdated states, and both the `cli` and plain-text output.
- Use `skip_if_not_installed()` only for a test that needs a real member package.

## Documentation

- Articles in `vignettes/` keep `eval: false` if they call `library(mediationverse)`: R CMD check builds vignettes before
  the package is installed. `scripts/check-article-code.R` runs that code instead, so every example must work.
- `pkgdown/index.md` is the website home page; `README.md` is the GitHub page. Keep their claims in step.
- `pkgdown/extra.scss` follows rforge's Yazd standard. Edit only between the `package-local` markers.
- Describe members by what they do. P_med is a probability (0.5 is neutral), not evidence for an effect. `medrobust`
  handles misclassification, not unmeasured confounding.
- Say that causal effects need no unmeasured confounding, positivity and consistency wherever an article interprets one.
- The main install command is the same in the README (twice), `pkgdown/index.md`, Getting Started and the package help. Change all
  of them and `scripts/check-install.R` together.
- After a release, wait until r-universe serves the new version before announcing it.
- Do not hardcode another package's latest version in prose; link to its release notes.
- Add user-visible changes to `NEWS.md` under the development version.

## Code style

- tidyverse style, `snake_case`, `TRUE`/`FALSE`, `vapply()` rather than `sapply()`.
- Call other packages with `pkg::fun()`. No `library()` in package code, except in `mediationverse_attach()` and `pkg_attach()`,
  whose job is to attach packages.
- Internal functions get a short comment and `@noRd`. Exported functions need `@param`, `@return` and `@examples`.
- Adding a dependency needs a good reason: `Imports` is `cli` and `medfit` only.

## Git

`main` (releases) ← `dev` (integration) ← feature branches. Pull requests target `dev`. Conventional commit messages.
Project state and blockers are in `.STATUS`.
