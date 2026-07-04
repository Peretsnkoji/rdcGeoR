test_that("exporter_carte cree reellement le fichier", {
  skip_if_not_installed("sf")
  sortie <- file.path(tempdir(), "test_export_rdc.png")
  on.exit(unlink(sortie), add = TRUE)

  res <- exporter_carte(carte_rdc(), sortie, largeur = 4, hauteur = 4)
  expect_true(file.exists(sortie))
  expect_identical(res, sortie)
})

test_that("exporter_carte valide ses arguments", {
  expect_error(exporter_carte("pas un ggplot", "x.png"), "ggplot")
  skip_if_not_installed("sf")
  expect_error(exporter_carte(carte_rdc(), 1), "chaine")
})
