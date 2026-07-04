test_that("liste_provinces renvoie les 26 provinces (hors ligne)", {
  result <- liste_provinces()
  expect_type(result, "character")
  expect_length(result, 26L)
  expect_true("Kinshasa" %in% result)
  expect_false(is.unsorted(result))
})

test_that("chercher_province est insensible a la casse, accents, tirets", {
  expect_true("Kinshasa" %in% chercher_province("kinshasa"))
  expect_length(chercher_province("kivu"), 2L)
  expect_setequal(
    chercher_province("kasai"),
    c("Kasa\u00ef", "Kasa\u00ef-Central", "Kasa\u00ef-Oriental")
  )
  expect_true("Mai-Ndombe" %in% chercher_province("mai ndombe"))
  expect_length(chercher_province("zzz"), 0L)
})

test_that("chercher_province valide son argument", {
  expect_error(chercher_province(1L), "chaine")
  expect_error(chercher_province(c("a", "b")), "chaine")
})
