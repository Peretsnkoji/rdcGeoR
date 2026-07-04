# Carte des provinces de la RDC

Trace les 26 provinces de la République Démocratique du Congo, chacune
remplie d'une couleur distincte. Voir
[`geometries_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/geometries_rdc.md)
pour l'origine des données et la mise en cache.

## Usage

``` r
carte_provinces()
```

## Value

Un objet `ggplot`, ou `NULL` (de façon invisible) si les géométries des
provinces ne sont pas disponibles.

## Examples

``` r
# \donttest{
carte <- carte_provinces()
if (!is.null(carte)) print(carte)

# }
```
