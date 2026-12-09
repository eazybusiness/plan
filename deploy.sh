#!/usr/bin/env bash
# Kopiert die Gantt-Pläne (Quelle: ../<marke>/fortschritt/plan.html) nach <marke>/index.html und veröffentlicht
# per GitHub Pages auf https://plan.nilsowepeters.de/<marke>/ (Repo eazybusiness/plan, öffentlich, keine Preise!).
set -euo pipefail
cd "$(dirname "$0")"
for m in hope rosetta; do mkdir -p "$m"; cp "../$m/fortschritt/plan.html" "$m/index.html"; done
git add -A
git diff --cached --quiet && { echo "Keine Änderung."; exit 0; }
git commit -q -m "Planes actualizados $(date +%F)"
git push -q origin main
echo "Live in ca. 1 Min.: https://plan.nilsowepeters.de/hope/  https://plan.nilsowepeters.de/rosetta/"
