test_that("carte_choroplethe valide ses arguments", {
  expect_error(carte_choroplethe(list(), "x"), "sf")
  expect_error(carte_choroplethe(mtcars, "mpg"), "province")
  df <- data.frame(province = "Kinshasa", pop = 1)
  expect_error(carte_choroplethe(df, "absente"), "absente")
  expect_error(carte_choroplethe(df, 1), "chaine")
})

test_that("carte_choroplethe fonctionne avec un objet sf", {
  skip_if_not_installed("sf")
  nc <- sf::st_read(system.file("shape/nc.shp", package = "sf"),
                    quiet = TRUE)
  p <- carte_choroplethe(nc, "AREA")
  expect_s3_class(p, "ggplot")
  expect_error(carte_choroplethe(nc, "colonne_absente"), "absente")
})

test_that("carte_choroplethe joint un data.frame aux provinces", {
  skip_on_cran()
  skip_if_not_installed("curl")
  skip_if_offline()
  skip_if_not_installed("geodata")
  skip_if_not_installed("sf")
  skip_if(is.null(geometries_rdc("provinces")))

  p <- carte_choroplethe(provinces_rdc(), "superficie_km2")
  expect_s3_class(p, "ggplot")
})
