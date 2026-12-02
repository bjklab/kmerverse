#' @keywords internal
"_PACKAGE"

## usethis namespace: start
#' @importFrom utils packageVersion
## usethis namespace: end
NULL

# The kmerverse, in the order the packages are attached: from sample reports
# and SRA download to the downstream packages. A package attached later masks
# same-named exports of a package attached earlier.
core <- c(
  "lims2sra",
  "sra2lab",
  "smash2lab",
  "sylph2lab",
  "funprofiler2lab",
  "rgi2lab",
  "gtdb3h"
)

# Exports that more than one kmerverse package provides on purpose, as
# equivalent functions. None at present: the member packages export no
# names in common (tested in tests/testthat/test-kmerverse.R).
known_shared <- character(0)
