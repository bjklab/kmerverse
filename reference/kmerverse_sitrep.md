# Check that the kmerverse packages are installed and up to date

Compares the installed version of each kmerverse package with the
minimum version kmerverse requires and, if `check_github = TRUE`, with
the version on the package's GitHub `main` branch. Prints the command
that reinstalls any that are behind.

## Usage

``` r
kmerverse_sitrep(check_github = FALSE)
```

## Arguments

- check_github:

  Also read each package's latest version from GitHub? Needs an internet
  connection.

## Value

Invisibly, a data frame with one row per package: `package`,
`installed`, `required` and (if `check_github`) `github` versions, and
`behind`, `TRUE` if the installed version is missing or older than the
required (or GitHub) version.

## Examples

``` r
if (FALSE) { # \dontrun{
kmerverse_sitrep()
kmerverse_sitrep(check_github = TRUE)
} # }
```
