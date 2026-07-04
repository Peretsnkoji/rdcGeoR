#' Carte interactive des provinces de la RDC
#'
#' Produit une carte \pkg{leaflet} interactive affichant les provinces, avec
#' une étiquette au survol de chaque province. Voir [geometries_rdc()] pour
#' l'origine des données et la mise en cache.
#'
#' @return Un objet `leaflet`, ou `NULL` (de façon invisible) si les
#'   géométries des provinces ne sont pas disponibles.
#' @export
#'
#' @examples
#' \donttest{
#' carte <- carte_interactive_provinces()
#' if (!is.null(carte)) carte
#' }
carte_interactive_provinces <- function() {
  provinces <- geometries_rdc("provinces")
  if (is.null(provinces)) {
    return(invisible(NULL))
  }

  leaflet::leaflet(provinces) |>
    leaflet::addTiles() |>
    leaflet::addPolygons(
      label = ~province,
      weight = 1,
      fillOpacity = 0.6
    )
}
