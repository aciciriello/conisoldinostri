#!/bin/bash
# Pubblica su GitHub i dati appena aggiornati dal Mac (lo chiama aggiorna.py tramite PUBBLICA_CMD).
# GitHub Pages ripubblica il sito da solo a ogni push. Non fa nulla se i dati non sono cambiati.
set -euo pipefail
cd "$(dirname "$0")/.."

git diff --quiet -- site/data && { echo "Nessun dato cambiato: niente da pubblicare."; exit 0; }
sed -i '' "s#<lastmod>.*</lastmod>#<lastmod>$(date +%F)</lastmod>#" site/sitemap.xml
git add site/data site/sitemap.xml scripts/rapporti
git commit -q -m "Aggiornamento dati dal Mac del $(date +%d/%m/%Y)"
# se nel frattempo GitHub ha salvato i suoi dati (di ripiego), vincono quelli scaricati dal Mac;
# eventuali altre modifiche locali in corso vengono messe da parte e poi rimesse
git pull -q --rebase --autostash -X theirs
git push -q
echo "Dati pubblicati su GitHub."
