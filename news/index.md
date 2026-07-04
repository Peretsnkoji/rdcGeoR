# Changelog

## rdcGeoR 0.1.0

- Première version.
- Cartes hors ligne du pays avec
  [`carte_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_rdc.md)
  (contour national embarqué, source Natural Earth).
- Cartes des provinces avec
  [`carte_provinces()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_provinces.md),
  [`carte_province()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_province.md)
  et
  [`carte_interactive_provinces()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_interactive_provinces.md)
  (leaflet) ; géométries mises en cache localement après un premier
  téléchargement (COD-AB officiel d’OCHA/HDX, toponymie validée par
  l’INS ; GADM en dernier recours), ou embarquables via
  `data-raw/preparer_geometries.R`.
- [`carte_choroplethe()`](https://peretsnkoji.github.io/rdcGeoR/reference/carte_choroplethe.md)
  accepte un simple `data.frame` avec une colonne `province` et réalise
  la jointure automatiquement.
- Accès aux géométries avec
  [`geometries_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/geometries_rdc.md)
  ; gestion du cache avec
  [`vider_cache_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/vider_cache_rdc.md).
- Données de référence enrichies `provinces_rdc_data` : chef-lieu, code
  ISO 3166-2, superficie (km²) et ancienne province (avant 2015).
- Exploration avec
  [`liste_provinces()`](https://peretsnkoji.github.io/rdcGeoR/reference/liste_provinces.md),
  [`chercher_province()`](https://peretsnkoji.github.io/rdcGeoR/reference/chercher_province.md)
  (insensible aux accents) et
  [`provinces_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/provinces_rdc.md).
- Thème cartographique
  [`theme_rdc()`](https://peretsnkoji.github.io/rdcGeoR/reference/theme_rdc.md)
  et export via
  [`exporter_carte()`](https://peretsnkoji.github.io/rdcGeoR/reference/exporter_carte.md).
