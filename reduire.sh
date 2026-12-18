#!/usr/bin/env bash
# Première version à tester sous Linux, depuis le dossier des quatre archives.
# Les liens des fichiers Météo-France figurent dans sources.txt.
set -euo pipefail
export LC_ALL=C

# Préserver tout résultat précédent si une archive manque ou est illisible.
sortie=$(mktemp ./mesures.XXXXXX)
trap 'rm -f -- "$sortie"' EXIT
printf 'dep;station;nom;altitude;heure;T;QT;TX;QTX\n' > "$sortie"

for dep in 13 21 84 89; do
    fichier="H_${dep}_latest-2025-2026.csv.gz"
    gzip -dc "$fichier" | awk -F';' -v dep="$dep" '
        BEGIN { OFS=";" }
        NR == 1 {
            # Repérer les champs par leur nom au lieu de supposer leur position.
            for (i=1; i<=NF; i++) col[$i]=i
            n=split("NUM_POSTE NOM_USUEL ALTI AAAAMMJJHH T QT TX QTX", champs, " ")
            for (i=1; i<=n; i++) {
                if (!(champs[i] in col)) {
                    print "Champ absent : " champs[i] > "/dev/stderr"
                    exit 1
                }
            }
            next
        }
        $(col["AAAAMMJJHH"]) ~ /^2025/ {
            # Conserver les valeurs vides et les codes pour les contrôles Python.
            print dep, $(col["NUM_POSTE"]), $(col["NOM_USUEL"]), $(col["ALTI"]), $(col["AAAAMMJJHH"]), $(col["T"]), $(col["QT"]), $(col["TX"]), $(col["QTX"])
            lignes++
        }
        END { if (!lignes) exit 1 }
    ' >> "$sortie"
done
mv -- "$sortie" mesures_2025.csv
wc -l mesures_2025.csv
