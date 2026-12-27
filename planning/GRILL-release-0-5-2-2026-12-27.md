# Grill: mediationverse 0.5.2 release (2026-12-27)

Target: ship the `mediationverse_update()` fix (PR #67) and the "Which Package Do I Need?" article (PR #65).
Method: codebase-first read-only sweep, then one question per decision.

## Evidence (read 2026-12-27)

- 0.5.1 is released with the bug: `mediationverse_update()` fails when RMediation (CRAN) and missingmed (which pins
  `RMediation=Data-Wise/rmediation@v1.12.2`) are updated together.
- RMediation 1.12.2 fixes wrong indirect effects from `ci_mediation_data()` for serial and interaction fits; every release
  since 1.5.0 is affected, including CRAN's 1.11.3. RMediation's CRAN releases are on hold.
- r-universe serves RMediation 1.12.2, missingmed 0.12.3 and mediationverse 0.5.0.

## Decisions

## Decision Ledger

| # | Branch | Decision |
|---|---|---|
| 1 | Where 0.5.2 gets RMediation | GitHub, like medfit. Fixes the conflict at its root and delivers the wrong-results fix. Rejected: keep CRAN with a raised minimum (the recommended source could not meet it); keep PR #67 as merged (CRAN users are told 1.11.3 is up to date). |
| 2 | Guard against the missingmed pin | GitHub source plus the PR #67 `installed_by` rule: RMediation is never requested next to missingmed. Tested: any other RMediation commit conflicts with the pinned v1.12.2, so the source change alone would fail again. Rejected: r-universe as the source (redesign, can lag); loosening the pin in missingmed (other repo, 0.5.2 would wait). |
| 3 | RMediation minimum version | Raise from 1.5.0 to 1.12.2, so `sitrep(checks = TRUE)` fails on versions with silently wrong results, as for medfit before 0.5.0. Accepted cost: CRAN 1.11.3 users with simple models also fail. |
| 4 | CI check of the real update | Yes: pak resolves the default update without installing, on pull requests and weekly. Accepted cost: red checks caused by other repos or the network. |
| 5 | Reaching users stuck on 0.5.1 | Working command first in the 0.5.2 notes, a known-issue note on the published 0.5.1 release page, and a troubleshooting section on the website. |

## Settled without a question

- Version 0.5.2 from `dev` to `main`; GitHub and r-universe only, no CRAN submission.
- `Data-Wise/rmediation` joins `Remotes` (GitHub installs and CI still use them), so CI tests the version users get instead of CRAN's 1.11.3.
- Docs that call RMediation CRAN-sourced change with it: `?mediationverse_update`, README, registry tests, `NEWS.md`.

## Open Questions

- medfit released 0.29.0 during this session; the documented examples pass with it locally, CI has not run on it yet.
- `installed_by` is removed with decision 6.
| 6 | Update source (replaces 1 and 2) | r-universe for `mediationverse_update()`, so the `installed_by` rule goes. All members resolve together there. Decision 3 stands; decision 4 now resolves the r-universe install. See `BRAINSTORM-install-instructions-2026-12-27.md`. |
