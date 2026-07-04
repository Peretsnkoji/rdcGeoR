# Géométries de la RDC

Renvoie les limites administratives de la République Démocratique du
Congo sous forme d'objet sf.

## Usage

``` r
geometries_rdc(niveau = c("provinces", "pays"), telecharger = TRUE)
```

## Arguments

- niveau:

  `"provinces"` (par défaut) pour les 26 provinces, ou `"pays"` pour le
  contour national.

- telecharger:

  Si `TRUE` (par défaut), autorise le téléchargement lorsque ni le
  fichier embarqué ni le cache ne sont disponibles.

## Value

Un objet `sf` avec une colonne `province` (ou `pays`), ou `NULL` si les
données ne sont pas disponibles.

## Details

Le contour national (`niveau = "pays"`) est **embarqué dans le paquet**
(source : Natural Earth, domaine public) et fonctionne donc hors ligne.

Les limites des 26 provinces (`niveau = "provinces"`) sont recherchées
dans cet ordre : 1) fichier embarqué dans le paquet s'il a été généré
(voir le script `data-raw/preparer_geometries.R`) ; 2) cache local
persistant de l'utilisateur ; 3) téléchargement unique du COD-AB, les
limites administratives officielles de référence diffusées par OCHA sur
la plateforme HDX (toponymie validée par l'INS) ; 4) en dernier recours,
la base GADM via le paquet geodata s'il est installé (licence GADM :
usage non commercial). Le résultat est enregistré dans le cache
persistant pour les sessions suivantes.

Conformément à la politique du CRAN, la fonction échoue « proprement » :
si les données ne peuvent pas être obtenues, elle renvoie `NULL` avec un
message informatif, sans erreur ni avertissement.

## Examples

``` r
# Le contour national est embarque : fonctionne hors ligne.
pays <- geometries_rdc("pays")
if (!is.null(pays)) print(pays)
#> Simple feature collection with 1 feature and 2 fields
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 12.2105 ymin: -13.4576 xmax: 31.2715 ymax: 5.3749
#> Geodetic CRS:  WGS 84
#>                               pays iso3                       geometry
#> 1 Republique democratique du Congo  COD MULTIPOLYGON (((16.525 -1.8...

# \donttest{
# Les provinces peuvent necessiter un telechargement au premier appel.
prov <- geometries_rdc("provinces")
if (!is.null(prov)) head(prov)
#> Simple feature collection with 6 features and 1 field
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 12.20566 ymin: -8.129065 xmax: 21.02327 ymax: 2.126356
#> Geodetic CRS:  WGS 84
#>        province                       geometry
#> 1      Kinshasa MULTIPOLYGON (((15.4069 -4....
#> 2 Kongo-Central MULTIPOLYGON (((12.40408 -6...
#> 3        Kwango MULTIPOLYGON (((17.29953 -7...
#> 4         Kwilu MULTIPOLYGON (((18.72566 -6...
#> 5    Mai-Ndombe MULTIPOLYGON (((17.35625 -3...
#> 6      Équateur MULTIPOLYGON (((16.589 -1.7...
# }
```
