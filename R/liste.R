#' Liste des provinces de la RDC
#'
#' Renvoie les noms des 26 provinces de la République Démocratique du Congo.
#' Cette fonction fonctionne hors ligne : elle s'appuie sur le jeu de données
#' embarqué [provinces_rdc_data].
#'
#' @return Un vecteur de caractères contenant les 26 noms de provinces,
#'   triés par ordre alphabétique.
#' @export
#'
#' @examples
#' liste_provinces()
liste_provinces <- function() {
  sort(provinces_rdc_data$province)
}

#' Rechercher une province
#'
#' Recherche les provinces dont le nom contient le texte fourni. La
#' comparaison est insensible à la casse, aux accents et aux tirets.
#'
#' @param texte Chaîne de caractères : nom complet ou partiel à rechercher.
#'
#' @return Un vecteur de caractères des provinces correspondantes (vide si
#'   aucune correspondance).
#' @export
#'
#' @examples
#' chercher_province("kivu")
#' chercher_province("kasai")
chercher_province <- function(texte) {
  if (!is.character(texte) || length(texte) != 1L) {
    stop("`texte` doit etre une unique chaine de caracteres.", call. = FALSE)
  }

  provinces <- liste_provinces()
  provinces[grepl(normaliser_nom(texte), normaliser_nom(provinces),
                  fixed = TRUE)]
}
