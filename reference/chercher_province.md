# Rechercher une province

Recherche les provinces dont le nom contient le texte fourni. La
comparaison est insensible à la casse, aux accents et aux tirets.

## Usage

``` r
chercher_province(texte)
```

## Arguments

- texte:

  Chaîne de caractères : nom complet ou partiel à rechercher.

## Value

Un vecteur de caractères des provinces correspondantes (vide si aucune
correspondance).

## Examples

``` r
chercher_province("kivu")
#> [1] "Nord-Kivu" "Sud-Kivu" 
chercher_province("kasai")
#> [1] "Kasaï"          "Kasaï-Central"  "Kasaï-Oriental"
```
