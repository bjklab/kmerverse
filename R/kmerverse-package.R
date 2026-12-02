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
# equivalent functions. `conda_bin()` finds the conda executable in both
# lims2sra and sra2lab; each reads its own option (`lims2sra.conda`,
# `sra2lab.conda`), so call it with `pkg::` if you set one of them.
known_shared <- c("conda_bin")
