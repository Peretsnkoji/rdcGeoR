#' Carte des provinces de la RDC
#'
#' Trace les 26 provinces de la République Démocratique du Congo, chacune
#' remplie d'une couleur distincte. Voir [geometries_rdc()] pour l'origine
#' des données et la mise en cache.
#'
#' @return Un objet `ggplot`, ou `NULL` (de façon invisible) si les
#'   géométries des provinces ne sont pas disponibles.
#' @export
#'
#' @examples
#' \donttest{
#' carte <- carte_provinces()
#' if (!is.null(carte)) print(carte)
#' }
carte_provinces <- function() {
  provinces <- geometries_rdc("provinces")
  if (is.null(provinces)) {
    return(invisible(NULL))
  }

  ggplot2::ggplot(provinces) +
    ggplot2::geom_sf(ggplot2::aes(fill = .data[["province"]]),
                     color = "white") +
    ggplot2::labs(
      title = "Provinces de la RDC",
      fill = "Province",
      caption = "Source : GADM (gadm.org)"
    ) +
    theme_rdc()
}
