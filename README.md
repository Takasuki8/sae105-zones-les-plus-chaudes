# SAÉ 1.05 — Déterminer les zones les plus chaudes

**BUT Réseaux et Télécommunications · Sujet 11 · 2026–2027**

**Binôme** — Étienne Ngnagoia et Nathorshana Thambipillai

## Question étudiée

La zone où l’on observe le pic de température le plus élevé est-elle aussi la plus chaude en moyenne ? Nous comparerons les classements obtenus en faisant varier la période et l’échelle géographique.

| Paramètre | Choix prévus |
| --- | --- |
| Durée | Heure, jour, semaine, mois ou année |
| Échelle | Station, département ou région |

## Méthode prévue

1. Sélectionner les [relevés horaires de Météo-France](https://www.data.gouv.fr/datasets/donnees-climatologiques-de-base-horaires) et justifier le périmètre retenu.
2. Extraire en Bash les colonnes utiles et les observations de la période étudiée.
3. Contrôler en Python les mesures manquantes et les indicateurs de qualité, puis calculer les moyennes et les pics.
4. Comparer les classements et illustrer les résultats dans le compte rendu.

## Avancement

Projet en cours. Le [script de prétraitement](reduire.sh), un [extrait des données](extrait_20250701_14UTC.csv) et le [journal de bord](JOURNAL.md) sont disponibles. Les scripts Python et le rapport PDF seront ajoutés après vérification par le binôme.
