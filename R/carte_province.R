#' Carte d'une province de la RDC
#'
#' Trace le contour d'une seule province, identifiée par son nom. La
#' correspondance est insensible à la casse, aux accents et aux tirets
#' (`"kasai central"` trouve `"Kasaï-Central"`).
#'
#' @param province Chaîne de caractères : nom de la province à représenter.
#'
#' @return Un objet `ggplot`, ou `NULL` (de façon invisible) si les
#'   géométries des provinces ne sont pas disponibles.
#' @export
#'
#' @examples
#' \donttest{
#' carte <- carte_province("Kinshasa")
#' if (!is.null(carte)) print(carte)
#' }
carte_province <- function(province) {
  if (!is.character(province) || length(province) != 1L) {
    stop("`province` doit etre une unique chaine de caracteres.",
         call. = FALSE)
  }

  provinces <- geometries_rdc("provinces")
  if (is.null(provinces)) {
    return(invisible(NULL))
  }

  cible <- provinces[
    normaliser_nom(provinces$province) == normaliser_nom(province), ,
    drop = FALSE
  ]
  if (nrow(cible) == 0L) {
    stop(
      "Province introuvable : '", province,
      "'. Utilisez liste_provinces() pour voir les noms disponibles.",
      call. = FALSE
    )
  }

  ggplot2::ggplot(cible) +
    ggplot2::geom_sf(fill = "gray80", color = "black") +
    ggplot2::labs(title = paste("Province :", cible$province[1])) +
    theme_rdc()
}
