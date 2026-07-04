# Prepare le jeu de donnees `provinces_rdc_data` embarque dans le paquet.
# Sources :
# - Decoupage administratif de 2015 (Constitution de 2006, art. 2 ;
#   loi organique n 15/006 du 25 mars 2015 pour les chefs-lieux).
# - Codes ISO 3166-2:CD (norme ISO).
# - Superficies (km2) : INS, Annuaire statistique RDC 2020, Kinshasa,
#   mars 2021, Tableau 28 << Superficie et population estimee de la RDC
#   par province en 2019 >>, p. 29 (source du tableau : Ministere de
#   l Interieur / calculs INS). Verification effectuee valeur par valeur.
#   NB : la somme des 26 provinces vaut 2 345 000 km2 ; le total national
#   publie est de 2 345 410 km2.

provinces_rdc_data <- data.frame(
  province = c(
    "Bas-Uele", "\u00c9quateur", "Haut-Katanga", "Haut-Lomami", "Haut-Uele",
    "Ituri", "Kasa\u00ef", "Kasa\u00ef-Central", "Kasa\u00ef-Oriental",
    "Kinshasa", "Kongo-Central", "Kwango", "Kwilu", "Lomami", "Lualaba",
    "Mai-Ndombe", "Maniema", "Mongala", "Nord-Kivu", "Nord-Ubangi",
    "Sankuru", "Sud-Kivu", "Sud-Ubangi", "Tanganyika", "Tshopo", "Tshuapa"
  ),
  chef_lieu = c(
    "Buta", "Mbandaka", "Lubumbashi", "Kamina", "Isiro",
    "Bunia", "Tshikapa", "Kananga", "Mbuji-Mayi",
    "Kinshasa", "Matadi", "Kenge", "Bandundu", "Kabinda", "Kolwezi",
    "Inongo", "Kindu", "Lisala", "Goma", "Gbadolite",
    "Lusambo", "Bukavu", "Gemena", "Kalemie", "Kisangani", "Boende"
  ),
  code_iso = c(
    "CD-BU", "CD-EQ", "CD-HK", "CD-HL", "CD-HU",
    "CD-IT", "CD-KS", "CD-KC", "CD-KE",
    "CD-KN", "CD-BC", "CD-KG", "CD-KL", "CD-LO", "CD-LU",
    "CD-MN", "CD-MA", "CD-MO", "CD-NK", "CD-NU",
    "CD-SA", "CD-SK", "CD-SU", "CD-TA", "CD-TO", "CD-TU"
  ),
  superficie_km2 = c(
    148331, 103902, 132425, 108204, 89683,
    65658, 95631, 59500, 9545,
    9965, 53920, 89974, 78533, 56426, 121308,
    127243, 132250, 58141, 59483, 56644,
    104331, 64791, 51648, 134940, 199567, 132957
  ),
  ancienne_province = c(
    "Orientale", "\u00c9quateur", "Katanga", "Katanga", "Orientale",
    "Orientale", "Kasa\u00ef-Occidental", "Kasa\u00ef-Occidental",
    "Kasa\u00ef-Oriental",
    "Kinshasa", "Bas-Congo", "Bandundu", "Bandundu", "Kasa\u00ef-Oriental",
    "Katanga",
    "Bandundu", "Maniema", "\u00c9quateur", "Nord-Kivu", "\u00c9quateur",
    "Kasa\u00ef-Oriental", "Sud-Kivu", "\u00c9quateur", "Katanga",
    "Orientale", "\u00c9quateur"
  ),
  stringsAsFactors = FALSE
)

stopifnot(
  nrow(provinces_rdc_data) == 26L,
  !anyDuplicated(provinces_rdc_data$province),
  !anyDuplicated(provinces_rdc_data$code_iso)
)

save(
  provinces_rdc_data,
  file = file.path("data", "provinces_rdc_data.rda"),
  compress = "xz",
  version = 2
)
