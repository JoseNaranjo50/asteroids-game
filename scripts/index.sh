#!/usr/bin/env bash
set -u

BASE_DIR="Velasco-Alejandra"
ERRORES=0

echo "=== 5.4 DESPLIEGUE SIMULADO ==="

# Validacion 1: Existencia de las 3 carpetas
echo "[1/3] Comprobando las 3 subcarpetas..."
CARPETAS=$(find "$BASE_DIR" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)
if [ "$CARPETAS" -eq 3 ]; then
  echo "OK: Se encontraron las 3 subcarpetas."
else
  echo "ERROR: Se esperaban 3 subcarpetas, se encontraron $CARPETAS."
  ERRORES=$((ERRORES + 1))
fi

# Validacion 2: Existencia de los 6 archivos .md
echo "[2/3] Comprobando los 6 archivos .md..."
ARCHIVOS=$(find "$BASE_DIR" -type f -name "*.md" 2>/dev/null | wc -l)
if [ "$ARCHIVOS" -eq 6 ]; then
  echo "OK: Se encontraron los 6 archivos Markdown."
else
  echo "ERROR: Se esperaban 6 archivos .md, se encontraron $ARCHIVOS."
  ERRORES=$((ERRORES + 1))
fi

# Validacion 3: Disponibilidad de Bash y acceso al directorio
echo "[3/3] Comprobando Bash y acceso al directorio..."
if command -v bash >/dev/null 2>&1 && [ -r "$BASE_DIR" ] && [ -x "$BASE_DIR" ]; then
  echo "OK: Bash disponible y acceso correcto a $BASE_DIR."
else
  echo "ERROR: Bash no disponible o sin permisos en $BASE_DIR."
  ERRORES=$((ERRORES + 1))
fi

echo "---------------------------------"
if [ "$ERRORES" -eq 0 ]; then
  echo "RESULTADO FINAL: DESPLIEGUE SIMULADO EXITOSO."
  exit 0
else
  echo "RESULTADO FINAL: DESPLIEGUE FALLIDO ($ERRORES errores)."
  exit 1
fi
