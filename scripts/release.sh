#!/usr/bin/env sh
# Publica una versión nueva: actualiza plugin.json, hace commit, crea el tag y hace push.
# Antes, agrega la sección "## [X.Y.Z]" en CHANGELOG.md.
# Uso: ./scripts/release.sh 4.1.0
set -e

V="$1"
case "$V" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "Uso: ./scripts/release.sh X.Y.Z (por ejemplo 4.1.0)"; exit 1 ;;
esac

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
MANIFEST=".claude-plugin/plugin.json"

grep -q "^## \[$V\]" CHANGELOG.md || { echo "Falta la sección '## [$V]' en CHANGELOG.md"; exit 1; }
git rev-parse -q --verify "refs/tags/v$V" >/dev/null && { echo "El tag v$V ya existe"; exit 1; }

sed "s/\"version\": *\"[^\"]*\"/\"version\": \"$V\"/" "$MANIFEST" > "$MANIFEST.tmp"
mv "$MANIFEST.tmp" "$MANIFEST"

git add -A
git commit -m "Release v$V"
git tag -a "v$V" -m "v$V"
git push origin HEAD "v$V"
echo "Publicado v$V. GitHub Actions va a crear el release con el .zip."
