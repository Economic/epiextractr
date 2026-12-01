test_that("format_month_ranges collapses consecutive months into ranges", {
  expect_equal(format_month_ranges(1:10), "1-10")
  expect_equal(format_month_ranges(c(1:3, 5, 7:8)), "1-3, 5, 7-8")
  expect_equal(format_month_ranges(4), "4")
})
