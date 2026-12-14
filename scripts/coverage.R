#!/usr/bin/env Rscript
# Measure test coverage of the box modules in src/package_name with covr (see
# ADR-009). With a file path arg (after `--` when invoked via `uvr run`), also
# writes a Cobertura XML report there, for upload to Codecov.
#
# covr instruments the functions of every box module object it finds in the
# environment its source files are sourced into, so the source file here is a
# generated one that box::use()s each module. The tests then run through
# testthat::test_dir(), which loads helper-module.r from the tests directory;
# box caches modules by path, so the tests call the instrumented functions.

args <- commandArgs(trailingOnly = TRUE)

src_dir <- "src/package_name"
r_files <- list.files(src_dir, pattern = "\\.r$")
r_files <- r_files[r_files != "__init__.r"] # re-export wiring, no own code

options(box.path = normalizePath(dirname(src_dir)))

source_file <- tempfile(fileext = ".R")
writeLines(
  sprintf("box::use(%s/%s)", basename(src_dir), sub("\\.r$", "", r_files)),
  source_file
)

test_file <- tempfile(fileext = ".R")
writeLines(
  sprintf(
    "testthat::test_dir(%s)",
    deparse(normalizePath(file.path(src_dir, "__tests__")))
  ),
  test_file
)

cov <- covr::file_coverage(source_files = source_file, test_files = test_file)
print(cov)

if (length(args) > 0) {
  covr::to_cobertura(cov, filename = args[[1]])
}
