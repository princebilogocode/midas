#!/usr/bin/env bash
# MIDAS — assemble public_html (front dist + admin + api) et crée le zip de déploiement.
# Usage : bash templates/package.sh   (à lancer depuis la racine du projet)
set -euo pipefail

ROOT="$(pwd)"
STAGE="$ROOT/deploy/_bundle_$(date +%Y%m%d%H%M%S)"
ZIP="$ROOT/deploy/site-public_html.zip"

echo "› Build du front…"
( cd "$ROOT/apps/web" && npm run build )

echo "› Assemblage dans $STAGE"
mkdir -p "$STAGE"
cp -R "$ROOT/apps/web/dist/." "$STAGE/"
cp -R "$ROOT/admin" "$STAGE/admin"
mkdir -p "$STAGE/api"
for d in config controllers lib scripts; do cp -R "$ROOT/api/$d" "$STAGE/api/$d"; done
cp "$ROOT/api/index.php" "$STAGE/api/"
mkdir -p "$STAGE/api/uploads/messages"
[ -f "$ROOT/api/uploads/.htaccess" ] && cp "$ROOT/api/uploads/.htaccess" "$STAGE/api/uploads/"
[ -f "$ROOT/api/uploads/.gitkeep" ] && cp "$ROOT/api/uploads/.gitkeep" "$STAGE/api/uploads/"
cp "$ROOT/deploy/.htaccess.public" "$STAGE/.htaccess"
cp "$ROOT/deploy/sitemap.php" "$STAGE/sitemap.php"

echo "› Création du zip"
rm -f "$ZIP"
( cd "$STAGE" && zip -r -q "$ZIP" . )
echo "OK → $ZIP"
