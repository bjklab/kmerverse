test_that("kmerverse_packages() lists the seven packages", {
  expect_equal(
    kmerverse_packages(),
    c("lims2sra", "sra2lab", "smash2lab", "sylph2lab",
      "funprofiler2lab", "rgi2lab", "gtdb3h")
  )
  expect_equal(kmerverse_packages(include_self = TRUE)[8], "kmerverse")
})

test_that("every kmerverse package has a minimum version", {
  req <- required_versions()
  expect_true(all(kmerverse_packages() %in% names(req)))
})

test_that("kmerverse packages share no exports beyond the known ones", {
  exports <- lapply(kmerverse_packages(), getNamespaceExports)
  all_exports <- unlist(exports)
  shared <- unique(all_exports[duplicated(all_exports)])
  expect_setequal(setdiff(shared, known_shared), character())
})

test_that("kmerverse_conflicts() returns a printable object", {
  x <- kmerverse_conflicts()
  expect_s3_class(x, "kmerverse_conflicts")
  expect_output(print(x))
})
