test_that("le contour national embarque se charge (hors ligne)", {
  skip_if_not_installed("sf")
  pays <- geometries_rdc("pays")
  expect_s3_class(pays, "sf")
  expect_equal(nrow(pays), 1L)
})

test_that("geometries_rdc valide son argument", {
  expect_error(geometries_rdc("continent"))
})

test_that("vider_cache_rdc opere dans un cache isole (sans toucher au vrai)", {
  skip_if_not_installed("withr")
  # Rediriger le cache vers un dossier temporaire : le cache reel de
  # l utilisateur n est jamais modifie par la suite de tests.
  withr::local_envvar(R_USER_CACHE_DIR = withr::local_tempdir())

  chemin <- vider_cache_rdc()
  expect_type(chemin, "character")
  expect_false(dir.exists(chemin))
})

test_that("les provinces se chargent depuis le reseau (cache isole)", {
  skip_on_cran()
  skip_if_not_installed("curl")
  skip_if_offline()
  skip_if_not_installed("sf")
  skip_if_not_installed("withr")

  withr::local_envvar(R_USER_CACHE_DIR = withr::local_tempdir())
  vider_cache_rdc()  # vide aussi le cache memoire de la session de test

  prov <- geometries_rdc("provinces")
  # Soit sf (succes), soit NULL (echec propre) : jamais d erreur.
  expect_true(is.null(prov) || inherits(prov, "sf"))
  if (inherits(prov, "sf")) {
    expect_true("province" %in% names(prov))
    expect_equal(nrow(prov), 26L)
    expect_true("Kinshasa" %in% prov$province)
    # Le cache persistant isole doit avoir ete ecrit.
    expect_true(
      file.exists(file.path(rdcGeoR:::repertoire_cache_rdc(),
                            "rdc_provinces.geojson"))
    )
  }
  vider_cache_rdc()
})
