
<!-- README.md est généré à partir de README.Rmd. Modifiez README.Rmd. -->

# rdcGeoR <a href="https://peretsnkoji.github.io/rdcGeoR/"><img src="man/figures/logo.png" align="right" height="139" alt="logo rdcGeoR" /></a>

<!-- badges: start -->
[![R-CMD-check](https://github.com/Peretsnkoji/rdcGeoR/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Peretsnkoji/rdcGeoR/actions/workflows/R-CMD-check.yaml)
[![Codecov test coverage](https://codecov.io/gh/Peretsnkoji/rdcGeoR/branch/main/graph/badge.svg)](https://app.codecov.io/gh/Peretsnkoji/rdcGeoR)
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

**rdcGeoR** fournit des outils pour visualiser, explorer et analyser les
données géographiques de la République Démocratique du Congo (RDC) :

- 🗺️ cartes du pays (**hors ligne**, contour embarqué) et de ses 26 provinces ;
- 📊 cartes choroplèthes avec **jointure automatique** sur les noms de
  provinces — un simple `data.frame` suffit ;
- 🔎 recherche de provinces insensible à la casse et aux accents ;
- 📚 données de référence embarquées : chefs-lieux, codes ISO 3166-2,
  superficies, anciennes provinces.

*In English:* **rdcGeoR** provides tools to visualise and analyse geographic
data for the Democratic Republic of the Congo: offline country map, maps of
the 26 provinces, choropleth maps with automatic joins on province names
(accent-insensitive), and built-in reference data (capitals, ISO 3166-2
codes, areas). Documentation is in French; the API is simple enough to use
from the examples.

## Installation

```r
# install.packages("pak")
pak::pak("Peretsnkoji/rdcGeoR")
```

## Exemple

```r
library(rdcGeoR)

# Donnees de reference embarquees (hors ligne)
head(provinces_rdc())
#>       province  chef_lieu code_iso superficie_km2 ancienne_province
#> 1     Bas-Uele       Buta    CD-BU         148331         Orientale
#> 2     Équateur   Mbandaka    CD-EQ         103902          Équateur
#> ...

# Recherche insensible aux accents
chercher_province("kasai")
#> [1] "Kasaï" "Kasaï-Central" "Kasaï-Oriental"

# Carte nationale : fonctionne hors ligne
carte_rdc()

# Choroplethe avec jointure automatique : un data.frame suffit
carte_choroplethe(provinces_rdc(), "superficie_km2")
```

## Données et licences

- **Contour national** : [Natural Earth](https://www.naturalearthdata.com/)
  (domaine public), embarqué dans le paquet.
- **Limites des provinces** : [COD-AB](https://data.humdata.org/dataset/cod-ab-cod),
  les limites administratives officielles de référence diffusées par OCHA
  (toponymie validée par l'INS), téléchargées au premier appel puis mises en
  cache localement ; la base [GADM](https://gadm.org) (usage non commercial)
  ne sert que de dernier recours. `vider_cache_rdc()` permet de vider le
  cache.
- **Tableau des provinces** : découpage administratif de 2015, norme
  ISO 3166-2:CD ; superficies : INS, [Annuaire statistique RDC
  2020](https://www.undp.org/fr/drcongo/publications/annuaire-statistique-rdc-2020),
  tableau 28, p. 29.

## Code de conduite

En contribuant à ce projet, vous acceptez d'en respecter le
[code de conduite](CODE_OF_CONDUCT.md).
