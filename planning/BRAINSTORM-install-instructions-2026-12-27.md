# Brainstorm: install instructions (2026-12-27)

One consistent set of install instructions for the release, exact-release and development versions.
Companion to `GRILL-release-0-5-2-2026-12-27.md`; decision 2 below replaces that ledger's decisions 1 and 2.

## Evidence

- Pages disagree: the home page leads with r-universe; the top of the README and Getting Started lead with GitHub.
- The README labels `pak::pak("Data-Wise/mediationverse")` "development", but it installs `main`, the release.
- All seven packages resolve together from r-universe (pak, no conflict, RMediation 1.12.2, missingmed 0.12.3).
- `pkg_latest()` already reads r-universe for GitHub members, while `mediationverse_update()` installs from GitHub.
- r-universe lists Mac binaries for R 4.5 and 4.6 only; a Homebrew R builds from source. It builds medsim from `dev`.

## Decisions

| # | Question | Decision | Rejected |
|---|---|---|---|
| 1 | Main command | r-universe with `install.packages()`, on every page | GitHub with pak; r-universe through pak |
| 2 | Source for `mediationverse_update()` | r-universe; the `installed_by` rule goes | GitHub option; keep GitHub |
| 3 | Dev site | A note shown only there, with the `@dev` command | Same note on both; only in "Other versions" |
| 4 | What the command installs | mediationverse, RMediation, probmed | mediationverse only; all seven |
| 5 | Keeping pages in step | CI check in `scripts/check-article-code.R` | One page with links; checklist |

## Main command (identical everywhere)

```r
install.packages(
  c("mediationverse", "RMediation", "probmed"),
  repos = c(
    "https://data-wise.r-universe.dev",
    "https://cloud.r-project.org"
  )
)
```

## Places

| Place | Shows |
|---|---|
| Home page, README (top and Installation), package help | Main command, then a link to "Other versions" |
| Getting Started | Main command, optional members, "Other versions" |
| Dev site only | "You are reading the development docs", with `pak::pak("Data-Wise/mediationverse@dev")` |
| Release notes | Main command; for 0.5.2 also the way out of the 0.5.1 update error |

"Other versions": exact release `pak::pak("Data-Wise/mediationverse@vX.Y.Z")`, for papers; development `@dev`.
Remove "no compiler needed"; say that binaries depend on the system and R version.

## Implementation notes

- Update: put r-universe before the user's own `repos`, keep their CRAN mirror, and restore the option with `on.exit()`.
- `source_matches()` already accepts r-universe for GitHub members; RMediation needs the same.
- After a release, wait until r-universe serves it before announcing.

## Test plan

- unit: update requests bare package names with r-universe first, restores `repos`, works without pak.
- integration: pak resolves the main command and the default update from r-universe, without installing (PRs and weekly).
- e2e: the pages-in-step check fails when one copy is changed; the dev note shows on `/dev/` and not on the release site.

## Documentation

NEWS, README, home page, Getting Started, package help, `?mediationverse_update`, CLAUDE.md (registry and update rules).

## Open Questions

- medsim: r-universe builds it from `dev`. Changing that is an edit to the r-universe registry, a separate repository.
- Member READMEs use their own formats (probmed still shows devtools). Aligning them needs work in those repositories.
