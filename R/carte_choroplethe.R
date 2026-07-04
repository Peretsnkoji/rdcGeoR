#' Carte choroplèthe des provinces de la RDC
#'
#' Représente une variable numérique sur une carte, chaque entité étant
#' colorée selon sa valeur (échelle continue \emph{viridis}).
#'
#' Deux usages sont possibles :
#' \itemize{
#'   \item `data` est un objet `sf` : il est cartographié tel quel ;
#'   \item `data` est un `data.frame` ordinaire contenant une colonne
#'     `province` : il est **automatiquement joint** aux géométries des
#'     provinces de la RDC (voir [geometries_rdc()]). La jointure est
#'     insensible à la casse et aux accents.
#' }
#'
#' @param data Objet `sf`, ou `data.frame` avec une colonne `province`.
#' @param variable Chaîne de caractères : nom de la colonne numérique à
#'   représenter.
#'
#' @return Un objet `ggplot`, ou `NULL` (de façon invisible) si la jointure
#'   était nécessaire mais que les géométries ne sont pas disponibles.
#' @export
#'
#' @examples
#' \donttest{
#' # Jointure automatique : superficies des provinces (donnees embarquees).
#' carte <- carte_choroplethe(provinces_rdc(), "superficie_km2")
#' if (!is.null(carte)) print(carte)
#' }
#'
#' # Avec un objet sf quelconque (fonctionne hors ligne) :
#' if (requireNamespace("sf", quietly = TRUE)) {
#'   nc <- sf::st_read(
#'     system.file("shape/nc.shp", package = "sf"),
#'     quiet = TRUE
#'   )
#'   carte_choroplethe(nc, "AREA")
#' }
carte_choroplethe <- function(data, variable) {
  if (!is.character(variable) || length(variable) != 1L) {
    stop("`variable` doit etre une unique chaine de caracteres.",
         call. = FALSE)
  }

  if (!inherits(data, "sf")) {
    if (!is.data.frame(data)) {
      stop("`data` doit etre un objet 'sf' ou un data.frame.", call. = FALSE)
    }
    if (!"province" %in% names(data)) {
      stop(
        "Pour la jointure automatique, `data` doit contenir une colonne ",
        "'province'.",
        call. = FALSE
      )
    }
    if (!variable %in% names(data)) {
      stop("La colonne '", variable, "' est absente du jeu de donnees.",
           call. = FALSE)
    }
    geom <- geometries_rdc("provinces")
    if (is.null(geom)) {
      return(invisible(NULL))
    }
    idx <- match(normaliser_nom(geom$province),
                 normaliser_nom(data$province))
    geom[[variable]] <- data[[variable]][idx]
    data <- geom
  } else if (!variable %in% names(data)) {
    stop("La colonne '", variable, "' est absente du jeu de donnees.",
         call. = FALSE)
  }

  ggplot2::ggplot(data) +
    ggplot2::geom_sf(ggplot2::aes(fill = .data[[variable]])) +
    ggplot2::scale_fill_viridis_c() +
    ggplot2::theme_minimal()
}
