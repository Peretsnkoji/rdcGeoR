# OPTIONNEL mais recommande — Embarquer les geometries des provinces
# -------------------------------------------------------------------
# Executer UNE FOIS, en local et connecte a Internet. Le fichier produit
# (inst/extdata/rdc_provinces.geojson) rend toutes les fonctions
# cartographiques totalement independantes du reseau.
#
# Source : COD-AB, limites administratives officielles de reference
# diffusees par OCHA sur HDX (toponymie validee par l'INS) :
# https://data.humdata.org/dataset/cod-ab-cod
#
# Le contour national (inst/extdata/rdc_pays.geojson) est deja embarque
# (source : Natural Earth, domaine public).
#
# ATTENTION : verifiez la taille finale (< 1 Mo conseille, ajuster `keep`).

library(sf)
library(rmapshaper)

# URL resolue via l'API HDX (rdcGeoR:::resoudre_url_cod_ab()), avec
# l'adresse constatee en juillet 2026 en secours. Si elle change encore,
# recuperer l'URL a jour sur https://data.humdata.org/dataset/cod-ab-cod.
url <- paste0(
  "https://data.humdata.org/dataset/f42132b9-8cc6-4201-b020-9259c56e8868/",
  "resource/7514482b-f7af-4654-8ea2-e8a34a6acb6a/download/",
  "cod_admin_boundaries.shp.zip"
)

archive <- tempfile(fileext = ".zip")
download.file(url, archive, mode = "wb")
dossier <- tempfile("cod_ab_")
fichiers <- unzip(archive, exdir = dossier)
shp <- fichiers[grepl("adm1.*\\.shp$", tolower(fichiers))][1]
prov <- sf::st_read(shp, quiet = TRUE)
stopifnot(nrow(prov) == 26L)

# Simplification (5 % des sommets) pour limiter la taille embarquee.
prov <- rmapshaper::ms_simplify(prov, keep = 0.05, keep_shapes = TRUE)

# Standardiser la colonne `province` sur les noms officiels du paquet.
load(file.path("data", "provinces_rdc_data.rda"))
normaliser <- function(x) {
  gsub("[^a-z]", "", stringi::stri_trans_general(tolower(x), "Latin-ASCII"))
}
# Detection du champ de noms par contenu (schema variable selon versions).
scores <- vapply(names(prov), function(ch) {
  x <- prov[[ch]]
  if (!is.character(x) && !is.factor(x)) return(0L)
  sum(normaliser(as.character(x)) %in% normaliser(provinces_rdc_data$province))
}, integer(1))
champ <- names(which.max(scores))
stopifnot(scores[champ] >= 20L)
noms_source <- as.character(prov[[champ]])
idx <- match(normaliser(noms_source), normaliser(provinces_rdc_data$province))
prov$province <- ifelse(
  is.na(idx), noms_source, provinces_rdc_data$province[idx]
)
stopifnot(sum(!is.na(idx)) == 26L)
prov <- prov[, "province"]

dir.create(file.path("inst", "extdata"), recursive = TRUE,
           showWarnings = FALSE)
sf::st_write(
  prov,
  file.path("inst", "extdata", "rdc_provinces.geojson"),
  delete_dsn = TRUE
)
message(
  "Taille : ",
  round(file.size(file.path("inst", "extdata",
                            "rdc_provinces.geojson")) / 1024),
  " Ko"
)
