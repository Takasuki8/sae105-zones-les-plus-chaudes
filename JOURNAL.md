# Journal de bord • SAÉ 1.05, sujet 11

Étienne Ngnagoia et Nathorshana Thambipillai

## 18 décembre 2026 — Sélection et contrôle des premières données

**Question de départ.** Une station qui enregistre la plus forte température appartient-elle forcément au département le plus chaud en moyenne ?

### Choix des fichiers

Le sujet demande de pouvoir comparer une heure, un jour, une semaine, un mois ou une année. Un fichier quotidien masquerait les différences entre le matin et l’après-midi. Les relevés horaires permettent de partir de la même mesure pour les cinq durées. Ils permettent aussi d’éviter le volume supplémentaire des relevés toutes les six minutes.

L’essai porte sur 2025, dernière année civile terminée. L’Yonne et la Côte-d’Or permettent une comparaison proche d’Auxerre. Le Vaucluse et les Bouches-du-Rhône apportent deux départements du sud de la France. Ces quatre départements servent à tester la méthode. Ils ne représentent ni la France entière ni deux régions complètes.

Sources consultées le 18 décembre 2026 • Météo-France, [données climatologiques horaires](https://www.data.gouv.fr/datasets/donnees-climatologiques-de-base-horaires) et [description des champs](https://static.data.gouv.fr/resources/donnees-climatologiques-de-base-horaires/20260603-085646/climatologie-donnees-horaires-descriptif-20260603.pdf). Les [quatre liens directs](sources.txt) pointent vers des archives évolutives. Les effectifs ci-dessous correspondent aux fichiers consultés pendant cette séance.

### Contrôle de l’extraction

| Département | Lignes brutes 2025–2026 | Lignes de 2025 | Stations présentes en 2025 |
|---|---:|---:|---:|
| 13 • Bouches-du-Rhône | 343 564 | 174 984 | 20 |
| 21 • Côte-d’Or | 412 900 | 210 604 | 25 |
| 84 • Vaucluse | 307 363 | 157 680 | 18 |
| 89 • Yonne | 343 777 | 175 200 | 20 |
| **Total hors en-têtes** | **1 407 604** | **718 468** | **83** |

Le contrôle en Python a comparé chaque ligne réduite aux champs de l’archive d’origine. Aucun doublon du couple station et heure n’a été trouvé dans les lignes de 2025. Les quatre CSV décompressés occupent ensemble 465,2 Mo. Le fichier réduit occupe 38,3 Mo, soit environ 92 % de moins. Ce gain vient à la fois du filtre sur l’année et de la sélection des champs.

### Pourquoi ces neuf colonnes ?

| Colonne de sortie | Origine et usage |
|---|---|
| dep | Département tiré du nom de l’archive |
| station, nom | NUM_POSTE identifie la station et NOM_USUEL permet de la lire sur un graphique |
| altitude | ALTI en mètres, pour discuter les écarts entre stations de plaine et de montagne |
| heure | AAAAMMJJHH en UTC pour les départements étudiés |
| T, QT | Température instantanée sous abri en °C et code qualité associé |
| TX, QTX | Maximum sous abri dans l’heure en °C et son propre code qualité |

Les températures sont déjà en degrés Celsius. Une valeur vide reste manquante. Pour le premier essai, seuls les codes 0 et 1 sont retenus pour les calculs. Le code 9 indique un premier filtrage et le code 2 une donnée douteuse. Les colonnes de qualité sont conservées pour pouvoir tester d’autres choix.

### Vérification sur une heure

Dans [l’extrait du 1er juillet 2025 à 14 h UTC](extrait_20250701_14UTC.csv), 82 stations ont une ligne. Cap Couronne n’a aucune température renseignée. On dispose donc de 81 températures instantanées valides. À Cadenet dans le Vaucluse, T atteint 40,9 °C. Dans l’Yonne, la somme des 20 températures vaut 747,8 °C, soit 37,39 °C en moyenne contre 36,91 °C pour les 18 stations du Vaucluse. Sur cette heure, le département de la station la plus chaude n’arrive donc pas en tête pour la moyenne.

### Prochaine séance

- Exécuter le [brouillon Bash](reduire.sh) sur Linux. Sous Windows, avec Git Bash, il a fonctionné le 18 décembre et son résultat est identique au contrôle Python (718 468 relevés).
- Tester manuellement la moyenne sur l’extrait, notamment le traitement de Cap Couronne.
- Choisir le périmètre des régions complètes et vérifier le rattachement de chaque département.
- Définir un minimum d’heures valides et vérifier qu’une saison entière ne manque pas à une station.

## Calendrier proposé

| Date cible | Étape vérifiable |
|---|---|
| 21 décembre | Prétraitement Bash vérifié et méthode de reproduction documentée |
| 28 décembre | Calculs Python par station et par département, tests sur des valeurs connues |
| 4 janvier | Régions et cinq durées, contrôle des 15 combinaisons |
| 7 janvier | Graphiques, discussion des limites et rédaction du PDF |
| 10 janvier | Relecture croisée, essai depuis un dépôt fraîchement téléchargé et préparation de l’oral |
| 11 janvier | Vérification de l’accès public et remise du lien sur Plubel après validation du binôme |

Échéance officielle du sujet • avant le 15 janvier 2027 à 17 h 30.
