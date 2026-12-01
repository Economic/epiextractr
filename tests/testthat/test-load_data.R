# Reading extracts emits no warnings (e.g., arrow deprecations)

test_that("loading annual files emits no warnings", {
  expect_no_warning(load_org_sample(2023:2024, year, wage, .quiet = TRUE))
})

test_that("loading monthly files emits no warnings", {
  expect_no_warning(load_org_sample(1979, year, wage, .quiet = TRUE))
})

test_that("loading from cps_files() paths emits no warnings", {
  files <- cps_files("org_sample", 2023:2024, .quiet = TRUE)
  expect_no_warning(load_org_sample(files, year, wage, .quiet = TRUE))
})

# Coverage notes print in the order years are requested

test_that("load notes appear in year order", {
  msgs <- capture_messages(load_org_sample(c(2025, 1979), year))
  gap <- grep("2025 excludes October", msgs)
  partial <- grep("1979 only includes month 1", msgs)
  expect_true(gap < partial)
})

test_that("cps_files notes appear in year order", {
  msgs <- capture_messages(cps_files("org_sample", c(2025, 1979)))
  gap <- grep("2025 excludes October", msgs)
  partial <- grep("1979 only includes month 1", msgs)
  expect_true(gap < partial)
})
