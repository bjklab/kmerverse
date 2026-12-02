# Changelog

## kmerverse 0.1.1

- Requires lims2sra \>= 0.3.1, which no longer exports `conda_bin()`, so
  the member packages no longer mask one another’s functions
  (`conda_bin()` is now sra2lab’s only).

## kmerverse 0.1.0

- First release. Installs and attaches lims2sra, sra2lab, smash2lab,
  sylph2lab, funprofiler2lab, rgi2lab and gtdb3h, and reports functions
  that mask one another
  ([`kmerverse_conflicts()`](https://bjklab.github.io/kmerverse/reference/kmerverse_conflicts.md)).
