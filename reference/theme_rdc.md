# Thème ggplot2 pour les cartes de la RDC

Un thème minimaliste (dérivé de
[`ggplot2::theme_minimal()`](https://ggplot2.tidyverse.org/reference/ggtheme.html))
adapté aux cartes : titre en gras, axes et grille masqués.

## Usage

``` r
theme_rdc()
```

## Value

Un objet `theme` de ggplot2, à ajouter à un graphique avec `+`.

## Examples

``` r
if (requireNamespace("ggplot2", quietly = TRUE)) {
  library(ggplot2)
  ggplot(mtcars, aes(wt, mpg)) +
    geom_point() +
    theme_rdc()
}
```
