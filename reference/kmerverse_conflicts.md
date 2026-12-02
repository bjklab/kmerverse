# Functions that mask one another

Lists the exports of attached kmerverse packages that share a name with
an export of another attached package, whether another kmerverse package
or any other (such as `stats` or `dplyr`). The package that comes first
on the search path, usually the one attached last, is the one R uses;
call the other with `pkg::fun()`.
[`library(kmerverse)`](https://bjklab.github.io/kmerverse/) prints this
list when it attaches the packages. Objects that are identical in both
packages are left out.

## Usage

``` r
kmerverse_conflicts(only = NULL)
```

## Arguments

- only:

  Character vector of package names. If given, only conflicts in which
  at least one of these packages takes part are listed.

## Value

A `kmerverse_conflicts` object: a named list, one element per
conflicting name, giving the packages that export it in search-path
order (the first one wins). It prints as a summary.

## Examples

``` r
if (FALSE) { # \dontrun{
library(kmerverse)
kmerverse_conflicts()
} # }
```
