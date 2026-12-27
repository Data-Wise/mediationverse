# Spec Delta: install and update from r-universe (0.5.2)

Status: approved for implementation (owner asked for spec, implementation and tests in one go, 2026-12-27)
Inputs: `BRAINSTORM-install-instructions-2026-12-27.md`, `GRILL-release-0-5-2-2026-12-27.md` (decisions 3-6), and an
independent adversarial review of the plan (findings folded in below).

## Objective

Every page shows one install command, and `mediationverse_update()` uses the same source. A user who follows either gets
versions that work together, is never moved to an older version, and is never given CRAN's RMediation 1.11.3, which gives
silently wrong results for some models.

## Current behavior

- The home page leads with r-universe; the README and Getting Started lead with GitHub.
- `mediationverse_update()` installs GitHub refs. missingmed's pinned RMediation can make that impossible (fixed for one
  case in PR #67).
- `sitrep(checks = TRUE)` accepts RMediation 1.5.0 and later, including the versions with wrong results.

## New behavior

### `mediationverse_update()`

1. Looks up each requested member's version on r-universe before doing anything.
2. If any version cannot be read, stops with an error that names the members. Nothing is installed. (Without this, pak and
   `install.packages()` silently fall through to CRAN.)
3. Keeps a member whose installed version is newer than r-universe's, and says so. (Bare names would downgrade it.)
4. Installs the rest by name with r-universe first in `repos`, then the user's own repositories. An unset or `@CRAN@` mirror
   becomes `https://cloud.r-project.org`. `options(repos)` is restored afterward.
5. A `repos` argument replaces the user's repositories, never r-universe. A `lib` argument is also where installed versions
   are read.
6. Without pak, uses `install.packages()` and then checks the installed versions, because that function only warns on
   failure. remotes is no longer used.
7. `only_outdated = TRUE` also skips members already at r-universe's version. `dry_run = TRUE` prints the same plan and
   installs nothing.

### Registry and checks

- `source` is `"r-universe"` for every member; `installed_by` and `source_expected()` go.
- RMediation's minimum version is 1.12.2.
- GitHub copies still count as coming from the recommended source: they are the same packages.
- Install hints show the r-universe command, never `install.packages("RMediation")` alone or `pak::pak("Data-Wise/...")`.

### Pages

- The same main command (mediationverse, RMediation, probmed from r-universe) in the README (both places), home page,
  Getting Started and package help.
- "Other versions" on Getting Started: exact release (`@vX.Y.Z`) and development (`@dev`).
- "Troubleshooting" on Getting Started: the 0.5.1 "Could not solve package dependencies" error and the way out.
- A bar with the `@dev` command, on the dev site only.

### CI

- `scripts/check-install.R` fails when a page's main command differs, when a page installs `Data-Wise/mediationverse`
  without a version, or when pak cannot resolve all members from r-universe at their minimum versions.

## Change from the brainstorm

The dev-site note sits in a bar above the page, not under the install command. Hidden text in `pkgdown/index.md` would reach
the release site's `llms.txt`. The bar is keyed on the `noindex` tag pkgdown adds to development sites, because the version
label has the same class on both sites and loses its `title` in the browser.

## Success criteria

- [ ] With medfit 0.29.0 installed and 0.28.0 on r-universe, an update leaves medfit alone.
- [ ] With r-universe unreachable, an update stops and nothing changes.
- [ ] A real default update on a copy of an old library completes with RMediation >= 1.12.2.
- [ ] The user's `repos` option is the same before and after, also after an error.
- [ ] Changing one copy of the main command makes `check-install.R` fail.
- [ ] The bar shows on a development build and not on a release build, on desktop and phone.
- [ ] All tests pass offline; R CMD check has no errors or warnings.

## Boundaries

- Always: tests first; tests offline and without optional members; `cli` and plain-text output in step.
- Ask first: merging to `main`, tagging, editing the published 0.5.1 release page.
- Never: network at load time; changes to other repositories; new entries in `Imports`.

## Out of scope (deferred)

- medsim is built from `dev` on r-universe: a registry change in another repository.
- Install instructions in the member packages' own READMEs.
- Waiting for r-universe after a release: a step in the release checklist, not code.
