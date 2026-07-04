# Environnement de cache en memoire (une copie par session R).
.rdc_cache <- new.env(parent = emptyenv())

# URL de secours du COD-AB (limites administratives officielles, OCHA/HDX).
# Toponymie validee par l'INS ; source : Referentiel Geographique Commun.
url_cod_ab <- function() {
  paste0(
    "https://data.humdata.org/dataset/f42132b9-8cc6-4201-b020-9259c56e8868/",
    "resource/7514482b-f7af-4654-8ea2-e8a34a6acb6a/download/",
    "cod_admin_boundaries.shp.zip"
  )
}

# Resout l'URL a jour du shapefile COD-AB via l'API CKAN de HDX, car les
# identifiants de ressources peuvent changer lors des mises a jour du jeu
# de donnees. Renvoie NULL en cas d'echec (l'URL de secours sera essayee).
resoudre_url_cod_ab <- function() {
  api <- "https://data.humdata.org/api/3/action/package_show?id=cod-ab-cod"
  fichier <- tempfile(fileext = ".json")
  ok <- tryCatch({
    utils::download.file(api, fichier, quiet = TRUE)
    TRUE
  }, error = function(e) FALSE, warning = function(w) FALSE)
  if (!ok || !file.exists(fichier)) {
    return(NULL)
  }
  contenu <- tryCatch(
    paste(readLines(fichier, warn = FALSE), collapse = ""),
    error = function(e) ""
  )
  # Premiere URL de telechargement d'un shapefile zippe (…SHP.zip).
  motifs <- regmatches(
    contenu,
    gregexpr("https://[^\"]+?[Ss][Hh][Pp]\\.zip", contenu)
  )[[1]]
  if (length(motifs) == 0L) {
    return(NULL)
  }
  motifs[1]
}

# Normalisation des noms : minuscules, sans accents, sans tirets/espaces.
normaliser_nom <- function(x) {
  x <- stringi::stri_trans_general(tolower(x), "Latin-ASCII")
  gsub("[^a-z]", "", x)
}

# Repertoire de cache persistant de l'utilisateur.
repertoire_cache_rdc <- function() {
  tools::R_user_dir("rdcGeoR", which = "cache")
}

#' Géométries de la RDC
#'
#' Renvoie les limites administratives de la République Démocratique du Congo
#' sous forme d'objet \pkg{sf}.
#'
#' Le contour national (`niveau = "pays"`) est **embarqué dans le paquet**
#' (source : Natural Earth, domaine public) et fonctionne donc hors ligne.
#'
#' Les limites des 26 provinces (`niveau = "provinces"`) sont recherchées
#' dans cet ordre : 1) fichier embarqué dans le paquet s'il a été généré
#' (voir le script `data-raw/preparer_geometries.R`) ; 2) cache local
#' persistant de l'utilisateur ; 3) téléchargement unique du COD-AB, les
#' limites administratives officielles de référence diffusées par OCHA sur
#' la plateforme HDX (toponymie validée par l'INS) ; 4) en dernier recours,
#' la base GADM via le paquet \pkg{geodata} s'il est installé (licence GADM :
#' usage non commercial). Le résultat est enregistré dans le cache persistant
#' pour les sessions suivantes.
#'
#' Conformément à la politique du CRAN, la fonction échoue « proprement » :
#' si les données ne peuvent pas être obtenues, elle renvoie `NULL` avec un
#' message informatif, sans erreur ni avertissement.
#'
#' @param niveau `"provinces"` (par défaut) pour les 26 provinces, ou
#'   `"pays"` pour le contour national.
#' @param telecharger Si `TRUE` (par défaut), autorise le téléchargement
#'   lorsque ni le fichier embarqué ni le cache ne sont disponibles.
#'
#' @return Un objet `sf` avec une colonne `province` (ou `pays`), ou `NULL`
#'   si les données ne sont pas disponibles.
#' @export
#'
#' @examples
#' # Le contour national est embarque : fonctionne hors ligne.
#' pays <- geometries_rdc("pays")
#' if (!is.null(pays)) print(pays)
#'
#' \donttest{
#' # Les provinces peuvent necessiter un telechargement au premier appel.
#' prov <- geometries_rdc("provinces")
#' if (!is.null(prov)) head(prov)
#' }
geometries_rdc <- function(niveau = c("provinces", "pays"),
                           telecharger = TRUE) {
  niveau <- match.arg(niveau)
  if (niveau == "pays") {
    return(charger_pays())
  }
  charger_provinces(telecharger = telecharger)
}

# --- Contour national (embarque, hors ligne) --------------------------------
charger_pays <- function() {
  if (!is.null(.rdc_cache$pays)) {
    return(.rdc_cache$pays)
  }
  fichier <- system.file("extdata", "rdc_pays.geojson", package = "rdcGeoR")
  if (!nzchar(fichier)) {
    return(NULL)
  }
  pays <- tryCatch(
    sf::st_read(fichier, quiet = TRUE),
    error = function(e) NULL
  )
  .rdc_cache$pays <- pays
  pays
}

# --- Provinces : embarque > cache > COD-AB (HDX) > GADM ---------------------
charger_provinces <- function(telecharger = TRUE) {
  if (!is.null(.rdc_cache$provinces)) {
    return(.rdc_cache$provinces)
  }

  # 1) Fichier embarque dans le paquet (si genere via data-raw).
  embarque <- system.file(
    "extdata", "rdc_provinces.geojson", package = "rdcGeoR"
  )
  if (nzchar(embarque)) {
    prov <- tryCatch(sf::st_read(embarque, quiet = TRUE),
                     error = function(e) NULL)
    if (!is.null(prov)) {
      .rdc_cache$provinces <- prov
      return(prov)
    }
  }

  # 2) Cache persistant de l'utilisateur.
  fichier_cache <- file.path(repertoire_cache_rdc(), "rdc_provinces.geojson")
  if (file.exists(fichier_cache)) {
    prov <- tryCatch(sf::st_read(fichier_cache, quiet = TRUE),
                     error = function(e) NULL)
    if (!is.null(prov)) {
      .rdc_cache$provinces <- prov
      return(prov)
    }
  }

  if (!isTRUE(telecharger)) {
    return(NULL)
  }

  # 3) COD-AB officiel (OCHA/HDX), puis 4) GADM en dernier recours.
  prov <- telecharger_cod_ab()
  if (is.null(prov)) {
    prov <- telecharger_gadm()
  }
  if (is.null(prov)) {
    message(
      "Impossible de recuperer les limites des provinces (connexion ",
      "Internet requise au premier appel). Reessayez une fois connecte."
    )
    return(NULL)
  }

  # Standardiser la colonne `province` sur les noms officiels du paquet.
  prov <- standardiser_provinces(prov)
  if (is.null(prov)) {
    message(
      "Les limites telechargees n ont pas pu etre associees aux noms ",
      "officiels des provinces. Signalez ce probleme sur ",
      "https://github.com/Peretsnkoji/rdcGeoR/issues."
    )
    return(NULL)
  }

  dir.create(repertoire_cache_rdc(), recursive = TRUE, showWarnings = FALSE)
  tryCatch(
    sf::st_write(prov, fichier_cache, quiet = TRUE, delete_dsn = TRUE),
    error = function(e) NULL
  )
  .rdc_cache$provinces <- prov
  prov
}

# Telechargement du COD-AB (shapefile zippe) depuis HDX, niveau 1.
telecharger_cod_ab <- function() {
  ancien_delai <- getOption("timeout")
  on.exit(options(timeout = ancien_delai), add = TRUE)
  options(timeout = max(300, ancien_delai))

  # URL resolue via l'API HDX en priorite, URL de secours ensuite.
  candidates <- unique(c(resoudre_url_cod_ab(), url_cod_ab()))
  archive <- NULL
  for (u in candidates) {
    essai <- tempfile(fileext = ".zip")
    ok <- tryCatch({
      utils::download.file(u, essai, mode = "wb", quiet = TRUE)
      file.exists(essai) && file.size(essai) > 10000
    }, error = function(e) FALSE, warning = function(w) FALSE)
    if (isTRUE(ok)) {
      archive <- essai
      break
    }
  }
  if (is.null(archive)) {
    return(NULL)
  }

  dossier <- tempfile("cod_ab_")
  fichiers <- tryCatch(
    utils::unzip(archive, exdir = dossier),
    error = function(e) character(0)
  )
  shp <- fichiers[grepl("adm1.*\\.shp$", tolower(fichiers))]
  if (length(shp) == 0L) {
    shp <- fichiers[grepl("\\.shp$", tolower(fichiers))]
  }
  if (length(shp) == 0L) {
    return(NULL)
  }

  for (f in shp) {
    prov <- tryCatch(sf::st_read(f, quiet = TRUE), error = function(e) NULL)
    if (!is.null(prov) && nrow(prov) == 26L) {
      return(prov)
    }
  }
  NULL
}

# Dernier recours : base GADM via le paquet geodata (usage non commercial).
telecharger_gadm <- function() {
  if (!requireNamespace("geodata", quietly = TRUE)) {
    return(NULL)
  }
  brut <- tryCatch(
    geodata::gadm(country = "COD", level = 1, path = tempdir()),
    error = function(e) NULL,
    warning = function(w) NULL
  )
  if (is.null(brut)) {
    return(NULL)
  }
  tryCatch(sf::st_as_sf(brut), error = function(e) NULL)
}

# Aligne la colonne `province` sur les noms officiels du paquet. Le champ
# contenant les noms est detecte PAR SON CONTENU : parmi les colonnes
# textuelles, on retient celle dont les valeurs correspondent le mieux aux
# 26 noms officiels (comparaison insensible a la casse et aux accents).
# Ainsi, le code reste valide quel que soit le schema de la source
# (COD-AB, GADM, ou toute mise a jour future de leurs champs).
standardiser_provinces <- function(prov) {
  officiels <- provinces_rdc_data$province
  officiels_norm <- normaliser_nom(officiels)

  colonnes_texte <- names(prov)[vapply(
    sf::st_drop_geometry(prov),
    function(x) is.character(x) || is.factor(x),
    logical(1)
  )]

  meilleur_champ <- NULL
  meilleur_score <- 0L
  for (ch in colonnes_texte) {
    score <- sum(normaliser_nom(as.character(prov[[ch]])) %in%
                   officiels_norm)
    if (score > meilleur_score) {
      meilleur_score <- score
      meilleur_champ <- ch
    }
  }

  # Exiger une correspondance franche (au moins 20 provinces sur 26).
  if (is.null(meilleur_champ) || meilleur_score < 20L) {
    return(NULL)
  }

  noms_source <- as.character(prov[[meilleur_champ]])
  idx <- match(normaliser_nom(noms_source), officiels_norm)
  prov$province <- ifelse(is.na(idx), noms_source, officiels[idx])
  prov[, "province"]
}

#' Vider le cache local de rdcGeoR
#'
#' Supprime les géométries enregistrées dans le cache persistant de
#' l'utilisateur (voir [geometries_rdc()]). Utile pour forcer un nouveau
#' téléchargement ou libérer de l'espace disque.
#'
#' @return Le chemin du répertoire de cache, de façon invisible.
#' @export
#'
#' @examples
#' vider_cache_rdc()
vider_cache_rdc <- function() {
  rep <- repertoire_cache_rdc()
  if (dir.exists(rep)) {
    unlink(rep, recursive = TRUE)
  }
  rm(list = ls(envir = .rdc_cache), envir = .rdc_cache)
  invisible(rep)
}
