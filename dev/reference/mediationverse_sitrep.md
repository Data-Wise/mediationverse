# Situation Report for the mediationverse Ecosystem

Prints a summary of the installed mediationverse packages, their
versions, and installation sources. Inspired by
`tidyverse::tidyverse_sitrep()`.

## Usage

``` r
mediationverse_sitrep(checks = FALSE, updates = FALSE, contracts = FALSE)
```

## Arguments

- checks:

  Logical. If `TRUE`, also run environment checks and print them after
  the report: installed members against the minimum versions the
  ecosystem requires (failing below it, e.g. medfit before 0.5.0),
  optional dependencies (OpenMx, needed for
  [`RMediation::mbco()`](https://data-wise.github.io/rmediation/reference/mbco.html)),
  and function conflicts among installed members. With `updates = TRUE`
  an `updates` check is added (a warning, never a failure, when a member
  is outdated). Default `FALSE` leaves the report unchanged apart from a
  one-line hint.

- updates:

  Logical. If `TRUE`, look up the newest version of each installed
  member on the Data-Wise r-universe and report which are outdated. This
  makes network requests (a few seconds at most); a failed lookup is
  reported as "Could not check", never an error. Default `FALSE` makes
  no requests.

- contracts:

  Logical. If `TRUE`, also check that the installed members still work
  together: a small simulated analysis is fitted with
  [`medfit::med()`](https://data-wise.github.io/medfit/reference/med.html)
  and handed to
  [`RMediation::ci_mediation_data()`](https://data-wise.github.io/rmediation/reference/ci_mediation_data.html)
  and
  [`probmed::pmed()`](https://data-wise.github.io/probmed/reference/pmed.html).
  Each installed member gets a `contract:<package>` row in the checks
  (`"fail"` with the error when a hand-off breaks). This runs real model
  code (a few seconds), leaves your random-number state untouched, and
  implies the checks report even when `checks = FALSE`. Members that are
  not installed are skipped. Default `FALSE` runs no model code.

## Value

Invisibly returns a data frame with columns `package`, `installed`,
`version`, `source` and `installed_from`. `installed_from` is detected
from the installed copy's `DESCRIPTION`: `"CRAN"`, `"GitHub"`,
`"r-universe"`, `"base"`, `"local"` (source or `load_all()` installs),
`"other"`, or `NA` (not installed or unreadable). `source` is the
*recommended* install source from the ecosystem registry
(`"r-universe"`). A `"GitHub"` copy of a member is the same package, so
it also counts as matching. With `updates = TRUE` two more columns are
added: `latest` (newest version on the recommended source, `NA` when
unknown or not installed) and `outdated` (`TRUE` when the installed
version is older than `latest`, `NA` when either is unknown). With
`checks = TRUE` (or `contracts = TRUE`) the checks are attached as the
`"checks"` attribute: a data frame with columns `check`, `status`
(`"pass"`, `"warn"` or `"fail"`), `message` and `fix`. Called mainly for
its side effect of printing the situation report.

## Examples

``` r
mediationverse_sitrep()
#> 
#> ── mediationverse situation report ─────────────────────────────────────────────
#> R 4.6.2 | Platform x86_64-pc-linux-gnu
#> mediationverse 0.5.1.9000
#> ────────────────────────────────────────────────────────────────────────────────
#> 
#> ── Core packages ──
#> 
#> ✔ medfit 0.29.0 (from GitHub) [recommended: r-universe]
#> ✔ probmed 0.9.0 (from GitHub) [recommended: r-universe]
#> ✔ RMediation 1.11.3 (from CRAN) [recommended: r-universe]
#> ✔ medrobust 0.5.0 (from GitHub) [recommended: r-universe]
#> ✔ medsim 0.7.0 (from GitHub) [recommended: r-universe]
#> ✖ missingmed (not installed) [recommended: r-universe]
#> Install: `install.packages("missingmed", repos =
#> c("https://data-wise.r-universe.dev", "https://cloud.r-project.org"))`
#> ────────────────────────────────────────────────────────────────────────────────
#> 
#> ── Install sources ──
#> 
#> ! RMediation installed from CRAN; recommended: r-universe
#> Run `mediationverse_sitrep(checks = TRUE)` for dependency checks.
#> Use `mediationverse_sitrep(updates = TRUE)` to check for newer versions.
mediationverse_sitrep(checks = TRUE)
#> 
#> ── mediationverse situation report ─────────────────────────────────────────────
#> R 4.6.2 | Platform x86_64-pc-linux-gnu
#> mediationverse 0.5.1.9000
#> ────────────────────────────────────────────────────────────────────────────────
#> 
#> ── Core packages ──
#> 
#> ✔ medfit 0.29.0 (from GitHub) [recommended: r-universe]
#> ✔ probmed 0.9.0 (from GitHub) [recommended: r-universe]
#> ✔ RMediation 1.11.3 (from CRAN) [recommended: r-universe]
#> ✔ medrobust 0.5.0 (from GitHub) [recommended: r-universe]
#> ✔ medsim 0.7.0 (from GitHub) [recommended: r-universe]
#> ✖ missingmed (not installed) [recommended: r-universe]
#> Install: `install.packages("missingmed", repos =
#> c("https://data-wise.r-universe.dev", "https://cloud.r-project.org"))`
#> ────────────────────────────────────────────────────────────────────────────────
#> 
#> ── Install sources ──
#> 
#> ! RMediation installed from CRAN; recommended: r-universe
#> ────────────────────────────────────────────────────────────────────────────────
#> 
#> ── Checks ──
#> 
#> ✔ All installed members can be loaded
#> ✔ medfit 0.29.0 meets the minimum 0.5.0
#> ✖ RMediation 1.11.3 is older than the required 1.12.2
#> Fix: install.packages("RMediation", repos =
#> c("https://data-wise.r-universe.dev", "https://cloud.r-project.org"))
#> ! Installed from a different source than recommended: RMediation (CRAN,
#> recommended r-universe)
#> Fix: Run mediationverse_update() if this was not intended
#> ! OpenMx is not installed; RMediation::mbco() will not work
#> Fix: install.packages("OpenMx")
#> ! 1 function exported by more than one member: extract_mediation
#> Fix: Call the version you want with package::function()
#> Use `mediationverse_sitrep(updates = TRUE)` to check for newer versions.
if (FALSE) { # \dontrun{
mediationverse_sitrep(updates = TRUE)  # contacts r-universe
mediationverse_sitrep(contracts = TRUE)  # fits a small analysis through the members
} # }
```
