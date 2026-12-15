#!/usr/bin/env bash
set -e

echo "=== INICIANDO DESPLIEGUE SIMULADO Y VALIDACIONES ==="

# Validación 3: Disponibilidad de Bash y acceso al directorio
echo "[Check 3] Verificando disponibilidad de Bash y acceso al directorio..."
if [ -n "$BASH_VERSION" ] && [ -d "Saavedra-Roberto" ] && [ -r "Saavedra-Roberto" ]; then
  echo "  -> OK: Bash activo ($BASH_VERSION) y directorio Saavedra-Roberto accesible."
else
  echo "  -> ERROR: Bash no disponible o sin acceso al directorio Saavedra-Roberto."
  exit 1
fi

# Validación 1: Existencia de las 3 subcarpetas
echo "[Check 1] Verificando existencia de las 3 subcarpetas..."
CARPETAS_ESPERADAS=("Saavedra-Roberto/controladores" "Saavedra-Roberto/modelos" "Saavedra-Roberto/servicios")
for carpeta in "${CARPETAS_ESPERADAS[@]}"; do
  if [ ! -d "$carpeta" ]; then
    echo "  -> ERROR: Falta la carpeta obligatoria '$carpeta'."
    exit 1
  fi
done
echo "  -> OK: Las 3 subcarpetas existen correctamente."

# Validación 2: Existencia de los 6 archivos .md
echo "[Check 2] Verificando existencia de los 6 archivos Markdown..."
NUM_MD=$(find Saavedra-Roberto -type f -name "*.md" | wc -l)
if [ "$NUM_MD" -eq 6 ]; then
  echo "  -> OK: Se encontraron exactamente $NUM_MD archivos .md."
else
  echo "  -> ERROR: Se esperaban 6 archivos .md, pero se encontraron $NUM_MD."
  exit 1
fi

echo "=== RESULTADO FINAL: TODAS LAS VALIDACIONES SUPERADAS (DESPLIEGUE EXITOSO) ==="
exit 0
