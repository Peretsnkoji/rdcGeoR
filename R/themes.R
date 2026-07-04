#' Thème ggplot2 pour les cartes de la RDC
#'
#' Un thème minimaliste (dérivé de [ggplot2::theme_minimal()]) adapté aux
#' cartes : titre en gras, axes et grille masqués.
#'
#' @return Un objet `theme` de \pkg{ggplot2}, à ajouter à un graphique avec `+`.
#' @export
#'
#' @examples
#' if (requireNamespace("ggplot2", quietly = TRUE)) {
#'   library(ggplot2)
#'   ggplot(mtcars, aes(wt, mpg)) +
#'     geom_point() +
#'     theme_rdc()
#' }
theme_rdc <- function() {
  ggplot2::theme_minimal() +
    ggplot2::theme(
      plot.title = ggplot2::element_text(face = "bold"),
      axis.text = ggplot2::element_blank(),
      axis.title = ggplot2::element_blank(),
      panel.grid = ggplot2::element_blank()
    )
}
