# rdcGeoR 0.1.0

* Première version.
* Cartes hors ligne du pays avec `carte_rdc()` (contour national embarqué,
  source Natural Earth).
* Cartes des provinces avec `carte_provinces()`, `carte_province()` et
  `carte_interactive_provinces()` (leaflet) ; géométries mises en cache
  localement après un premier téléchargement (COD-AB officiel d'OCHA/HDX,
  toponymie validée par l'INS ; GADM en dernier recours), ou embarquables via
  `data-raw/preparer_geometries.R`.
* `carte_choroplethe()` accepte un simple `data.frame` avec une colonne
  `province` et réalise la jointure automatiquement.
* Accès aux géométries avec `geometries_rdc()` ; gestion du cache avec
  `vider_cache_rdc()`.
* Données de référence enrichies `provinces_rdc_data` : chef-lieu, code
  ISO 3166-2, superficie (km²) et ancienne province (avant 2015).
* Exploration avec `liste_provinces()`, `chercher_province()` (insensible
  aux accents) et `provinces_rdc()`.
* Thème cartographique `theme_rdc()` et export via `exporter_carte()`.
