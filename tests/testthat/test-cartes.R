test_that("carte_rdc fonctionne hors ligne", {
  skip_if_not_installed("sf")
  p <- carte_rdc()
  expect_s3_class(p, "ggplot")
})

test_that("carte_province valide son argument", {
  expect_error(carte_province(123), "chaine")
  expect_error(carte_province(c("a", "b")), "chaine")
})

test_that("theme_rdc renvoie un theme ggplot2", {
  expect_s3_class(theme_rdc(), "theme")
})
