# Provinces de la RDC et leurs attributs

Renvoie le tableau de référence des 26 provinces de la République
Démocratique du Congo : chef-lieu, code ISO 3166-2, superficie et
province d'origine avant le découpage de 2015.

## Usage

``` r
provinces_rdc()
```

## Value

Un `data.frame` de 26 lignes et 5 colonnes. Voir
[provinces_rdc_data](https://peretsnkoji.github.io/rdcGeoR/reference/provinces_rdc_data.md)
pour le détail des colonnes.

## Examples

``` r
head(provinces_rdc())
#>       province  chef_lieu code_iso superficie_km2 ancienne_province
#> 1     Bas-Uele       Buta    CD-BU         148331         Orientale
#> 2     Équateur   Mbandaka    CD-EQ         103902          Équateur
#> 3 Haut-Katanga Lubumbashi    CD-HK         132425           Katanga
#> 4  Haut-Lomami     Kamina    CD-HL         108204           Katanga
#> 5    Haut-Uele      Isiro    CD-HU          89683         Orientale
#> 6        Ituri      Bunia    CD-IT          65658         Orientale
```
