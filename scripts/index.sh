#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="Caceres-Kevin-NO-EXISTE"

echo "=== Comprobacion 1: Acceso y Bash ==="
echo "Shell: ${BASH_VERSION:-desconocido}"
test -d "$BASE_DIR" && test -r "$BASE_DIR" && echo "OK: acceso a $BASE_DIR"

echo "=== Comprobacion 2: 3 subcarpetas ==="
dirs=$(find "$BASE_DIR" -mindepth 1 -maxdepth 1 -type d | sort)
dir_count=$(printf '%s\n' "$dirs" | grep -c . || true)
echo "$dirs"
test "$dir_count" -eq 3 && echo "OK: 3 subcarpetas encontradas"

echo "=== Comprobacion 3: 6 archivos .md ==="
md_files=$(find "$BASE_DIR" -type f -name "*.md" | sort)
md_count=$(printf '%s\n' "$md_files" | grep -c . || true)
echo "$md_files"
test "$md_count" -eq 6 && echo "OK: 6 archivos .md encontrados"

echo "=== RESULTADO FINAL: DESPLIEGUE SIMULADO OK ==="
