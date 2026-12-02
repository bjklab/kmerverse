# The kmerverse packages

The packages that
[`library(kmerverse)`](https://bjklab.github.io/kmerverse/) attaches, in
the order it attaches them.

## Usage

``` r
kmerverse_packages(include_self = FALSE)
```

## Arguments

- include_self:

  Include kmerverse itself?

## Value

A character vector of package names.

## Examples

``` r
kmerverse_packages()
#> [1] "lims2sra"        "sra2lab"         "smash2lab"       "sylph2lab"      
#> [5] "funprofiler2lab" "rgi2lab"         "gtdb3h"         
```
