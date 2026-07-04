#' @keywords internal
"_PACKAGE"

## usethis namespace: start
#' @importFrom rlang .data
## usethis namespace: end
NULL

# Le jeu de donnees embarque est reference par plusieurs fonctions du
# paquet ; cette declaration evite la NOTE << no visible binding for
# global variable >> de R CMD check.
utils::globalVariables("provinces_rdc_data")
