# La grippe aux urgences en France (2021-2026)

## Contexte et questions
La grippe revient chaque hiver et fait grimper les passages aux urgences.
Ce projet cherche à répondre à quatre questions :
1. Comment évolue la grippe aux urgences en Île-de-France depuis 2021 ?
2. Quelle saison a été la plus forte ?
3. Quelles régions ont été les plus touchées en 2025-2026 et à quel moment ?
4. Quelles classes d'âge sont les plus concernées ?

## Données
- **Source** : Santé publique France, portail Odissé, jeu « Grippe : passages aux urgences et actes SOS Médecins ».
- **Contenu** : données hebdomadaires par région et par classe d'âge, de janvier 2021 à décembre 2026 (33 480 lignes).
- **Indicateur utilisé** : le taux de passages aux urgences pour grippe. Définition : [à compléter d'après la page du jeu de données].
- Les données SOS Médecins contiennent beaucoup de valeurs manquantes : elles ne sont pas analysées.

## Méthode
- Lecture et renommage des colonnes avec `readr` et `dplyr`.
- Filtrage par région et classe d'âge (« Tous âges » pour comparer les régions).
- Recherche du maximum de chaque saison (de juillet à juin) et de chaque région.
- Visualisation avec `ggplot2`.

## Résultats

### 1. Une vague chaque hiver
En Île-de-France, la grippe progresse chaque hiver autour de la fin de l'année. L'hiver 2022-2023 est le plus fort (pic d'environ 8 800), devant 2024-2025 (environ 7 200) et 2025-2026 (environ 6 100). 2021-2022 est atypique, avec deux petits pics : cette particularité est peut-être liée au contexte sanitaire de l'époque (hypothèse non vérifiée).
![Évolution](evolution_idf.png)

### 2. Des régions inégalement touchées
En 2025-2026, la Guadeloupe, la Guyane, la Corse et PACA ont les pics les plus élevés. L'Île-de-France est 5e, Mayotte est la plus basse.
![Régions](pic_regions.png)

### 3. Un pic quasi simultané
La plupart des régions atteignent leur pic fin décembre 2025. Pays de la Loire, Hauts-de-France, Grand Est et Bretagne le suivent environ une semaine plus tard. La Martinique est en janvier, et la Réunion a son propre calendrier.
![Dates](date_pic.png)

### 4. Les enfants en première ligne
En Île-de-France, les 0-4 ans ont le taux le plus élevé (environ 11 800), puis les 5-14 ans (environ 9 900). Les 15-64 ans et les 65 ans et plus sont plus bas (environ 4 300 et 4 800).
![Âges](age_idf.png)

## Limites
- Un taux n'est pas un nombre de cas : il ne dit pas combien de personnes sont concernées.
- Les petites populations (Corse, Guyane, Mayotte) varient beaucoup d'une semaine à l'autre.
- Le calendrier de l'outre-mer diffère : le pic de la Réunion est au bord de la fenêtre étudiée (juillet à juin).
- Un pic ne mesure ni la durée ni la gravité de l'épidémie.
- La saison 2026-2027 est en cours : elle n'est pas comparée.

## Pour aller plus loin
- Comparer les hospitalisations après passage aux urgences.
- Mesurer la durée de chaque épidémie et pas seulement son pic.
- Comparer avec la bronchiolite ou le Covid-19.

## Fichiers
- `grippe.R` : script complet
- `*.png` : graphiques
