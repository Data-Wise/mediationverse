Run the pre-commit checks for mediationverse

mediationverse is a meta-package: it installs, attaches and checks other packages, and fits no models. Read `CLAUDE.md`
first. Run every phase that applies to the change, and report the actual results (counts, notes), not only "passed".

## Phase 1: Review the change

```bash
git status
git diff
```

- [ ] Only files that belong to this change are modified
- [ ] No estimator, `mediate()` function or S7 class was added; those belong in a member package
- [ ] No new hardcoded list of packages; members come from `mv_registry()`
- [ ] `Imports` is still only `cli` and `medfit`

## Phase 2: Documentation

If roxygen comments changed:

```bash
Rscript -e 'devtools::document()'
```

Then check that `DESCRIPTION` did not change: a newer roxygen2 rewrites its pinned `Config/roxygen2/version`.

If the README, `pkgdown/` or an article changed, run the code it shows. The script uses the **installed** mediationverse,
so install first:

```bash
R CMD INSTALL .
Rscript scripts/check-article-code.R
Rscript -e 'pkgdown::check_pkgdown()'
```

- [ ] `README.md` and `pkgdown/index.md` still agree
- [ ] User-visible changes are in `NEWS.md` under the development version

## Phase 3: Tests and R CMD check

```bash
scripts/check-local.sh
```

This runs the tests, then R CMD check without the vignettes. For a quick loop, use `scripts/check-local.sh --tests-only` or
one file, such as `Rscript -e 'devtools::test(filter = "sitrep")'`.

- [ ] 0 test failures
- [ ] 0 errors and 0 warnings from R CMD check. A note about a hidden `.git` is expected in a git worktree
- [ ] New behavior has tests for the installed, absent, broken and outdated states, and for `cli` and plain-text output
- [ ] Tests pass offline and without the optional members

## Phase 4: Commit

Look for secrets in what you are about to commit:

```bash
git add <files>
git diff --cached
```

Commit only if the user asked for it, on a feature branch, with a conventional message:

```
fix: report broken members in mediationverse_sitrep()

A member that is installed but does not load is now "broken", not "absent".
```

Pull requests target `dev`, never `main`.

## When something fails

- **A test:** run its file with `devtools::test(filter = "...")`, and check whether it also fails on `dev`.
- **A documented example:** a new release of a member package may have changed. Check that package's release notes
  before changing the example.
- **A member package itself:** report it in that package's repository. Ask before changing it.
