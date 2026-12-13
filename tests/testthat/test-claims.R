test_that("group-CV errors and RMSE are internally consistent", {
  r <- read_result("polyglot_sar_group_cv_results.csv")
  m <- read_result("polyglot_sar_metrics.csv")
  expect_equal(nrow(r), m$n_compounds)
  expect_equal(length(unique(r$chem_series)), m$n_series)
  expect_lte(max(abs(r$abs_err - abs(r$pic50 - r$group_cv_pred))), 0.002)
  expect_equal(sqrt(mean((r$pic50 - r$group_cv_pred)^2)), m$group_cv_rmse, tolerance = 0.01)
})

test_that("group CV beats predicting the overall mean potency", {
  r <- read_result("polyglot_sar_group_cv_results.csv")
  expect_lt(read_result("polyglot_sar_metrics.csv")$group_cv_rmse, stats::sd(r$pic50))
})

test_that("Python AD table and R results describe the same compounds", {
  ad <- read_result("py_sar_ad_table.csv")
  r <- read_result("polyglot_sar_group_cv_results.csv")
  expect_setequal(ad$compound_id, r$compound_id)
  expect_lte(mean(as.character(ad$outside_ad_90) %in% c("True", "TRUE")), 0.2)
})
