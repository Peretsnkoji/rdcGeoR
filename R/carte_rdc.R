#' Carte nationale de la RDC
#'
#' Trace le contour national de la République Démocratique du Congo. Les
#' données sont embarquées dans le paquet (source : Natural Earth, domaine
#' public) : cette fonction fonctionne **hors ligne**.
#'
#' @return Un objet `ggplot`.
#' @export
#'
#' @examples
#' carte_rdc()
carte_rdc <- function() {
  rdc <- geometries_rdc("pays")
  if (is.null(rdc)) {
    stop("Donnees du contour national introuvables dans le paquet.",
         call. = FALSE)
  }

  ggplot2::ggplot(rdc) +
    ggplot2::geom_sf(fill = "gray90", color = "black") +
    ggplot2::labs(
      title = "Republique Democratique du Congo",
      caption = "Source : Natural Earth"
    ) +
    theme_rdc()
}
