# Données de l’étude de cas

Source pédagogique fournie avec le mémoire MediCureX. Le fichier trimestres.csv regroupe les ventes de Sheet1 du classeur salesdata.xlsx en 40 cellules. Le fichier calendrier_alternatif.csv conserve les volumes regroupés selon calendarquarter.

| Champ | Définition |
|---|---|
| periode | Indice trimestriel de 1 à 20, à partir de 2018 T1 |
| marque | 1 pour MediCureX, 0 pour tous les autres produits |
| n, n_prix | Nombre de lignes et nombre de lignes tarifées |
| volume | Somme des quantités |
| somme_prix_volume | Somme des prix multipliés par les quantités sur les lignes tarifées |
| volume_avec_prix | Quantités correspondantes |
| moy_log_volume, moy_log_prix | Moyennes des logarithmes naturels sur les lignes disponibles |

Pour reconstruire les agrégats, placer dans prive/ à la racine les fichiers ventes.csv (colonnes year, quarter, calendarquarter, MediCureX, volume, unit_price, en-têtes sans espaces superflus) et volumes_source.csv (copie de volume_ventes.csv). Lancer d’abord `source("scripts/preparation.R", encoding="UTF-8")`, puis le script principal. L’étape facultative permet de contrôler le calendrier sur les données détaillées.
