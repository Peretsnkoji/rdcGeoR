# Cartographier les provinces de la RDC

``` r

library(rdcGeoR)
```

Cette vignette suit un cas d’usage complet : **représenter la superficie
des 26 provinces de la République Démocratique du Congo sur une carte
choroplèthe**, puis exporter le résultat.

## 1. Explorer les données de référence (hors ligne)

`rdcGeoR` embarque un tableau de référence des 26 provinces issues du
découpage administratif de 2015 : chef-lieu, code ISO 3166-2, superficie
et province d’origine.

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

Quelles sont les cinq plus grandes provinces ?

``` r

d <- provinces_rdc()
head(d[order(-d$superficie_km2), c("province", "superficie_km2")], 5)
#>        province superficie_km2
#> 25       Tshopo         199567
#> 1      Bas-Uele         148331
#> 24   Tanganyika         134940
#> 26      Tshuapa         132957
#> 3  Haut-Katanga         132425
```

La recherche de provinces est insensible à la casse, aux accents et aux
tirets — pratique pour nettoyer des données saisies à la main :

``` r

chercher_province("kasai")
#> [1] "Kasaï"          "Kasaï-Central"  "Kasaï-Oriental"
chercher_province("mai ndombe")
#> [1] "Mai-Ndombe"
```

## 2. La carte nationale (hors ligne)

Le contour du pays est embarqué dans le paquet (source : Natural Earth,
domaine public) : aucune connexion n’est nécessaire.

``` r

carte_rdc()
```

![](rdcGeoR_files/figure-html/carte-pays-1.png)

## 3. La carte choroplèthe : jointure automatique

C’est la fonctionnalité centrale du paquet :
[`carte_choroplethe()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_choroplethe.md)
accepte un simple `data.frame` contenant une colonne `province` et le
**joint automatiquement** aux géométries des provinces. Nul besoin de
manipuler des objets spatiaux soi-même.

Les géométries des provinces sont téléchargées une seule fois depuis le
[COD-AB](https://data.humdata.org/dataset/cod-ab-cod), les limites
administratives officielles de référence diffusées par OCHA (toponymie
validée par l’INS), puis conservées dans un cache local persistant : les
appels suivants fonctionnent hors ligne.

``` r

# Superficie des provinces, directement depuis les donnees embarquees :
carte_choroplethe(provinces_rdc(), "superficie_km2")
```

Le même mécanisme fonctionne avec vos propres données. Par exemple, avec
un tableau de résultats d’enquête par province :

``` r

enquete <- data.frame(
  province = c("Kinshasa", "Nord-Kivu", "kasai central"),  # accents libres
  taux = c(0.62, 0.48, 0.55)
)
carte_choroplethe(enquete, "taux")
```

## 4. Autres cartes

``` r

# Les 26 provinces colorees
carte_provinces()

# Une province seule
carte_province("Nord-Kivu")

# Carte interactive (leaflet), avec etiquettes au survol
carte_interactive_provinces()
```

## 5. Exporter

``` r

carte <- carte_choroplethe(provinces_rdc(), "superficie_km2")
exporter_carte(carte, "superficie_provinces.png", largeur = 8, hauteur = 7)
```

## Gestion du cache

Les géométries téléchargées sont conservées dans un répertoire
utilisateur standard. Pour le vider (forcer un nouveau téléchargement,
libérer de l’espace) :

``` r

vider_cache_rdc()
```
