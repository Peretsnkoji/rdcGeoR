test_that("provinces_rdc_data est complet et coherent", {
  d <- provinces_rdc_data
  expect_s3_class(d, "data.frame")
  expect_named(d, c("province", "chef_lieu", "code_iso",
                    "superficie_km2", "ancienne_province"))
  expect_equal(nrow(d), 26L)
  expect_false(anyDuplicated(d$province) > 0)
  expect_false(anyDuplicated(d$code_iso) > 0)
  expect_true(all(grepl("^CD-[A-Z]{2}$", d$code_iso)))
  expect_true(all(d$superficie_km2 > 0))
  # Somme exacte du Tableau 28 de l'Annuaire statistique RDC 2020 (INS).
  expect_identical(sum(d$superficie_km2), 2345000)
  expect_identical(d$superficie_km2[d$province == "Kwilu"], 78533)
  expect_identical(d$superficie_km2[d$province == "Sud-Kivu"], 64791)
  expect_identical(d$chef_lieu[d$code_iso == "CD-KE"], "Mbuji-Mayi")
})

test_that("provinces_rdc renvoie le jeu de donnees", {
  expect_identical(provinces_rdc(), provinces_rdc_data)
})
