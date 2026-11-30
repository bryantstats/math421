test_that("summarize_numeric returns the right values", {
  out <- summarize_numeric(c(1, 2, 3))
  expect_equal(out[["n"]], 3)
  expect_equal(out[["mean"]], 2)
  expect_equal(out[["min"]], 1)
  expect_equal(out[["max"]], 3)
})

test_that("summarize_numeric removes missing values", {
  out <- summarize_numeric(c(1, NA, 3))
  expect_equal(out[["n"]], 2)
})

test_that("summarize_numeric rejects non-numeric input", {
  expect_error(summarize_numeric(c("a", "b")), "numeric")
})
