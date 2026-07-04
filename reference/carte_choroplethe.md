# Carte choroplèthe des provinces de la RDC

Représente une variable numérique sur une carte, chaque entité étant
colorée selon sa valeur (échelle continue *viridis*).

## Usage

``` r
carte_choroplethe(data, variable)
```

## Arguments

- data:

  Objet `sf`, ou `data.frame` avec une colonne `province`.

- variable:

  Chaîne de caractères : nom de la colonne numérique à représenter.

## Value

Un objet `ggplot`, ou `NULL` (de façon invisible) si la jointure était
nécessaire mais que les géométries ne sont pas disponibles.

## Details

Deux usages sont possibles :

- `data` est un objet `sf` : il est cartographié tel quel ;

- `data` est un `data.frame` ordinaire contenant une colonne `province`
  : il est **automatiquement joint** aux géométries des provinces de la
  RDC (voir
  [`geometries_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/geometries_rdc.md)).
  La jointure est insensible à la casse et aux accents.

## Examples

``` r
# \donttest{
# Jointure automatique : superficies des provinces (donnees embarquees).
carte <- carte_choroplethe(provinces_rdc(), "superficie_km2")
if (!is.null(carte)) print(carte)

# }

# Avec un objet sf quelconque (fonctionne hors ligne) :
if (requireNamespace("sf", quietly = TRUE)) {
  nc <- sf::st_read(
    system.file("shape/nc.shp", package = "sf"),
    quiet = TRUE
  )
  carte_choroplethe(nc, "AREA")
}
```
