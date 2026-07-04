# Provinces de la RDC : chefs-lieux, codes ISO, superficies

Un jeu de données de référence sur les 26 provinces de la République
Démocratique du Congo issues du découpage administratif de 2015.

## Usage

``` r
provinces_rdc_data
```

## Format

Un `data.frame` de 26 lignes et 5 colonnes :

- province:

  Nom officiel de la province.

- chef_lieu:

  Chef-lieu de la province (loi organique n° 15/006 du 25 mars 2015).

- code_iso:

  Code ISO 3166-2 de la province (p. ex. `"CD-NK"`).

- superficie_km2:

  Superficie en kilomètres carrés. Valeurs vérifiées une à une contre :
  INS, *Annuaire statistique RDC 2020*, tableau 28 « Superficie et
  population estimée de la RDC par province en 2019 », p. 29 (source du
  tableau : Ministère de l'Intérieur / calculs INS). La somme des 26
  provinces vaut 2 345 000 km² ; le total national publié est de 2 345
  410 km². D'autres publications gouvernementales donnent des valeurs
  légèrement différentes pour certaines provinces ; ce paquet suit
  l'INS.

- ancienne_province:

  Province d'origine dans l'ancien découpage à 11 provinces (avant
  2015).

## Source

Institut National de la Statistique (INS), Annuaire statistique RDC
2020, Kinshasa, mars 2021, tableau 28, p. 29
(<https://www.undp.org/fr/drcongo/publications/annuaire-statistique-rdc-2020>)
; loi organique n° 15/006 du 25 mars 2015 (chefs-lieux) ; norme ISO
3166-2:CD.

## Examples

``` r
head(provinces_rdc_data)
#>       province  chef_lieu code_iso superficie_km2 ancienne_province
#> 1     Bas-Uele       Buta    CD-BU         148331         Orientale
#> 2     Équateur   Mbandaka    CD-EQ         103902          Équateur
#> 3 Haut-Katanga Lubumbashi    CD-HK         132425           Katanga
#> 4  Haut-Lomami     Kamina    CD-HL         108204           Katanga
#> 5    Haut-Uele      Isiro    CD-HU          89683         Orientale
#> 6        Ituri      Bunia    CD-IT          65658         Orientale
# Les 5 plus grandes provinces :
head(provinces_rdc_data[order(-provinces_rdc_data$superficie_km2), ], 5)
#>        province  chef_lieu code_iso superficie_km2 ancienne_province
#> 25       Tshopo  Kisangani    CD-TO         199567         Orientale
#> 1      Bas-Uele       Buta    CD-BU         148331         Orientale
#> 24   Tanganyika    Kalemie    CD-TA         134940           Katanga
#> 26      Tshuapa     Boende    CD-TU         132957          Équateur
#> 3  Haut-Katanga Lubumbashi    CD-HK         132425           Katanga
```
