## R CMD check results

0 errors | 0 warnings | 1 note

* Il s'agit d'une première soumission au CRAN.
* La note « checking for future file timestamps ... unable to verify current
  time » observée localement (Windows 11, R 4.4.1) est un artefact de
  l'environnement local (service d'horloge inaccessible) sans lien avec le
  paquet.

## Environnements de test

* Windows 11 x64, R 4.4.1 (local) : 0 erreur, 0 avertissement, 1 note
  (horodatage, environnementale).
* win-builder (R-devel) et R-hub : voir résultats joints à la soumission.

## Accès réseau et cache

* Le contour national est embarqué dans le paquet (Natural Earth, domaine
  public) : `carte_rdc()` et ses exemples fonctionnent hors ligne.
* Les limites des 26 provinces sont téléchargées au premier appel depuis le
  COD-AB officiel diffusé par OCHA sur HDX (la base GADM, via le paquet
  'geodata' en Suggests, ne sert que de dernier recours), puis mises en
  cache dans
  `tools::R_user_dir("rdcGeoR", "cache")`. La fonction `vider_cache_rdc()`
  permet de supprimer ce cache.
* Conformément à la politique du CRAN, les fonctions dépendant du réseau
  échouent proprement (message informatif, renvoi de `NULL`, ni erreur ni
  avertissement) lorsque la ressource est indisponible.
* Les exemples dépendant du réseau sont dans `\donttest{}` ; les tests
  correspondants sont protégés par `skip_on_cran()` et `skip_if_offline()`.

## Langue

* La documentation est en français ; `Language: fr` est renseigné dans le
  DESCRIPTION.
