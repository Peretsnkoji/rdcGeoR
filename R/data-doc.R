#' Provinces de la RDC : chefs-lieux, codes ISO, superficies
#'
#' Un jeu de données de référence sur les 26 provinces de la République
#' Démocratique du Congo issues du découpage administratif de 2015.
#'
#' @format Un `data.frame` de 26 lignes et 5 colonnes :
#' \describe{
#'   \item{province}{Nom officiel de la province.}
#'   \item{chef_lieu}{Chef-lieu de la province (loi organique n° 15/006 du
#'     25 mars 2015).}
#'   \item{code_iso}{Code ISO 3166-2 de la province (p. ex. `"CD-NK"`).}
#'   \item{superficie_km2}{Superficie en kilomètres carrés. Valeurs
#'     vérifiées une à une contre : INS, \emph{Annuaire statistique
#'     RDC 2020}, tableau 28 « Superficie et population estimée de la RDC
#'     par province en 2019 », p. 29 (source du tableau : Ministère de
#'     l'Intérieur / calculs INS). La somme des 26 provinces vaut
#'     2 345 000 km² ; le total national publié est de 2 345 410 km².
#'     D'autres publications gouvernementales donnent des valeurs
#'     légèrement différentes pour certaines provinces ; ce paquet suit
#'     l'INS.}
#'   \item{ancienne_province}{Province d'origine dans l'ancien découpage à
#'     11 provinces (avant 2015).}
#' }
#' @source Institut National de la Statistique (INS), Annuaire statistique
#'   RDC 2020, Kinshasa, mars 2021, tableau 28, p. 29
#'   (<https://www.undp.org/fr/drcongo/publications/annuaire-statistique-rdc-2020>) ;
#'   loi organique n° 15/006 du 25 mars 2015 (chefs-lieux) ; norme
#'   ISO 3166-2:CD.
#'
#' @examples
#' head(provinces_rdc_data)
#' # Les 5 plus grandes provinces :
#' head(provinces_rdc_data[order(-provinces_rdc_data$superficie_km2), ], 5)
"provinces_rdc_data"
