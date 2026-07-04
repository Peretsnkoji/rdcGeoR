# Carte d'une province de la RDC

Trace le contour d'une seule province, identifiée par son nom. La
correspondance est insensible à la casse, aux accents et aux tirets
(`"kasai central"` trouve `"Kasaï-Central"`).

## Usage

``` r
carte_province(province)
```

## Arguments

- province:

  Chaîne de caractères : nom de la province à représenter.

## Value

Un objet `ggplot`, ou `NULL` (de façon invisible) si les géométries des
provinces ne sont pas disponibles.

## Examples

``` r
# \donttest{
carte <- carte_province("Kinshasa")
if (!is.null(carte)) print(carte)

# }
```
