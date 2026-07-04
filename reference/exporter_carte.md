# Exporter une carte dans un fichier

Enregistre un graphique ggplot2 dans un fichier image (le format est
déduit de l'extension du nom de fichier). Enveloppe
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html).

## Usage

``` r
exporter_carte(carte, fichier, largeur = 10, hauteur = 8)
```

## Arguments

- carte:

  Objet `ggplot` à enregistrer.

- fichier:

  Chaîne de caractères : chemin du fichier de sortie (p. ex.
  `"carte.png"`).

- largeur, hauteur:

  Dimensions de l'image en pouces.

## Value

Le chemin du fichier (`fichier`), renvoyé de façon invisible.

## Examples

``` r
sortie <- file.path(tempdir(), "exemple.png")
exporter_carte(carte_rdc(), sortie)
file.exists(sortie)
#> [1] TRUE
```
