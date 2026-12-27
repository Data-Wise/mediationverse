# Update mediationverse Packages

Updates the mediationverse packages to their versions on the [Data-Wise
r-universe](https://data-wise.r-universe.dev).

## Usage

``` r
mediationverse_update(
  packages = NULL,
  ...,
  only_outdated = FALSE,
  dry_run = FALSE
)
```

## Arguments

- packages:

  Character vector of package names to update. Default is mediationverse
  and all its members.

- ...:

  Additional arguments passed to the installation function, such as
  `lib`. `repos` replaces your own repositories; r-universe always comes
  first.

- only_outdated:

  Logical. If `TRUE`, also skip members that are already at the
  r-universe version. Members that are not installed, or that cannot be
  loaded, are still installed. Default `FALSE`.

- dry_run:

  Logical. If `TRUE`, print what would be installed and return it
  without installing anything. Default `FALSE`.

## Value

Invisibly returns a character vector of updated package names (with
`dry_run = TRUE`, the names that would be updated).

## Details

The version of each package on r-universe is looked up first, so this
needs a network connection, also with `dry_run = TRUE`. If a version
cannot be read, the function stops and installs nothing.

A package that is newer than the r-universe version, such as a
development version from GitHub, is kept and reported. To replace it,
use
[`install.packages()`](https://rdrr.io/r/utils/install.packages.html) or
[`pak::pak()`](https://pak.r-lib.org/reference/pak.html) directly.

Packages are installed with
[`pak::pak()`](https://pak.r-lib.org/reference/pak.html) if pak is
available, otherwise with
[`utils::install.packages()`](https://rdrr.io/r/utils/install.packages.html).
Other dependencies come from your own repositories
(`getOption("repos")`).

## Examples

``` r
if (FALSE) { # \dontrun{
# Update all packages
mediationverse_update()

# Update specific packages
mediationverse_update(c("medfit", "probmed"))

# Only what is outdated, and preview first
mediationverse_update(only_outdated = TRUE, dry_run = TRUE)
} # }
```
