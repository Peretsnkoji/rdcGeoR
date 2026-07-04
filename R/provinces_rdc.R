#' Provinces de la RDC et leurs attributs
#'
#' Renvoie le tableau de référence des 26 provinces de la République
#' Démocratique du Congo : chef-lieu, code ISO 3166-2, superficie et
#' province d'origine avant le découpage de 2015.
#'
#' @return Un `data.frame` de 26 lignes et 5 colonnes. Voir
#'   [provinces_rdc_data] pour le détail des colonnes.
#' @export
#'
#' @examples
#' head(provinces_rdc())
provinces_rdc <- function() {
  provinces_rdc_data
}
