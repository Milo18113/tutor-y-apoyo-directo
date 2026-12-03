#!/usr/bin/env sh
# Empaqueta el skill como .zip para claude.ai (Customize > Skills) y para instalarlo a mano.
# Uso: ./scripts/build-zip.sh   ->   dist/tutor-y-apoyo-directo-vX.Y.Z.zip
set -e

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$ROOT/.claude-plugin/plugin.json" | head -n 1)"
OUT="$ROOT/dist/tutor-y-apoyo-directo-v$VERSION.zip"

mkdir -p "$ROOT/dist"
rm -f "$OUT"
cd "$ROOT/skills"
zip -rq "$OUT" tutor-y-apoyo-directo -x '*.DS_Store'
echo "Listo: dist/$(basename "$OUT")"
