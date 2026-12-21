# La grippe aux urgences en France (2021-2026)

## Questions
Quand survient le pic de grippe chaque hiver, quelles régions et quels âges sont les plus touchés ?

## Données et outils
Santé publique France (Odissé) : passages aux urgences pour grippe par région et classe d'âge, hebdomadaire, de janvier 2021 à décembre 2026. R (readr, dplyr, ggplot2).

## Résultats
- Chaque hiver, une vague de grippe autour de la fin de l'année en Île-de-France. L'hiver 2022-2023 est le plus fort.
![Évolution](evolution_idf.png)

- Pic 2025-2026 : plus élevé en Guadeloupe, Guyane, Corse et PACA ; l'Île-de-France est 5e.
![Régions](pic_regions.png)

- La plupart des régions ont leur pic en même temps, fin décembre 2025.
![Dates](date_pic.png)

- En Île-de-France, les 0-4 ans ont le taux le plus élevé, puis les 5-14 ans.
![Âges](age_idf.png)

## Limites
- Taux et non nombres de cas (définition à préciser d'après Odissé).
- Petites populations : forte variabilité (Corse, Guyane, Mayotte).
- Calendrier différent en outre-mer.
- Valeurs manquantes, surtout dans SOS Médecins, qui n'est pas analysé.
- Saison 2026-2027 non terminée.
