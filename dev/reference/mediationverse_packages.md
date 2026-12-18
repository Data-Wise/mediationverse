# List mediationverse Packages

Lists all core packages in the mediationverse ecosystem along with their
installation status and versions.

## Usage

``` r
mediationverse_packages(include_self = TRUE)
```

## Arguments

- include_self:

  Logical. Include mediationverse itself in the list? Default is TRUE.

## Value

A data frame with columns:

- `package`: Package name

- `installed`: Logical, whether package is installed

- `version`: Package version (NA if not installed)

- `attached`: Logical, whether package is currently attached

## Examples

``` r
mediationverse_packages()
#> 
#> ── mediationverse packages ─────────────────────────────────────────────────────
#> ✔ mediationverse 0.5.0.9000 (attached)
#> ✔ medfit 0.24.2 (attached)
#> ✔ probmed 0.6.1
#> ✔ RMediation 1.11.3
#> ✔ medrobust 0.4.4
#> ✔ medsim 0.7.0
#> ✖ missingmed (not installed)
```
