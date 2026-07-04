#' Exporter une carte dans un fichier
#'
#' Enregistre un graphique \pkg{ggplot2} dans un fichier image (le format est
#' déduit de l'extension du nom de fichier). Enveloppe [ggplot2::ggsave()].
#'
#' @param carte Objet `ggplot` à enregistrer.
#' @param fichier Chaîne de caractères : chemin du fichier de sortie
#'   (p. ex. `"carte.png"`).
#' @param largeur,hauteur Dimensions de l'image en pouces.
#'
#' @return Le chemin du fichier (`fichier`), renvoyé de façon invisible.
#' @export
#'
#' @examples
#' sortie <- file.path(tempdir(), "exemple.png")
#' exporter_carte(carte_rdc(), sortie)
#' file.exists(sortie)
exporter_carte <- function(carte, fichier, largeur = 10, hauteur = 8) {
  if (!inherits(carte, "ggplot")) {
    stop("`carte` doit etre un objet ggplot.", call. = FALSE)
  }
  if (!is.character(fichier) || length(fichier) != 1L) {
    stop("`fichier` doit etre une unique chaine de caracteres.",
         call. = FALSE)
  }

  ggplot2::ggsave(
    filename = fichier, plot = carte,
    width = largeur, height = hauteur
  )
  invisible(fichier)
}
