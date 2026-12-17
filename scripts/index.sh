#!/usr/bin/env bash
set -u

BASE_DIR="Ferrin-Alexis"
CARPETAS=("nave" "entorno" "sistema")
ARCHIVOS_MD=(
  "$BASE_DIR/nave/control-vuelo.md"
  "$BASE_DIR/nave/armamento.md"
  "$BASE_DIR/entorno/asteroides.md"
  "$BASE_DIR/entorno/colisiones.md"
  "$BASE_DIR/sistema/puntuacion.md"
  "$BASE_DIR/sistema/sonido.md"
)

FALLOS=0

echo "=== 4. DESPLIEGUE SIMULADO - VALIDACIONES ==="

# 1. Disponibilidad de Bash y acceso al directorio
echo "[COMPROBACION 1] Disponibilidad de Bash y acceso al directorio:"
if command -v bash >/dev/null 2>&1 && [ -d "$BASE_DIR" ] && [ -r "$BASE_DIR" ] && [ -x "$BASE_DIR" ]; then
  echo "  OK: Bash disponible ($(bash --version | head -n 1)) y acceso valido a '$BASE_DIR'."
else
  echo "  ERROR: Problema con Bash o sin acceso a '$BASE_DIR'."
  FALLOS=$((FALLOS + 1))
fi

# 2. Existencia de las 3 carpetas
echo "[COMPROBACION 2] Existencia de las 3 subcarpetas en '$BASE_DIR':"
CARPETAS_OK=0
for c in "${CARPETAS[@]}"; do
  if [ -d "$BASE_DIR/$c" ]; then
    echo "  OK: Carpeta '$BASE_DIR/$c' encontrada."
    CARPETAS_OK=$((CARPETAS_OK + 1))
  else
    echo "  ERROR: Falta la carpeta '$BASE_DIR/$c'."
    FALLOS=$((FALLOS + 1))
  fi
done
echo "  Resumen carpetas: $CARPETAS_OK / ${#CARPETAS[@]}"

# 3. Existencia de los 6 archivos .md
echo "[COMPROBACION 3] Existencia de los 6 archivos .md:"
MD_OK=0
for f in "${ARCHIVOS_MD[@]}"; do
  if [ -f "$f" ]; then
    echo "  OK: Archivo '$f' encontrado."
    MD_OK=$((MD_OK + 1))
  else
    echo "  ERROR: Falta el archivo '$f'."
    FALLOS=$((FALLOS + 1))
  fi
done
echo "  Resumen archivos .md: $MD_OK / ${#ARCHIVOS_MD[@]}"

# Resultado final
echo "=== RESULTADO FINAL DEL DESPLIEGUE SIMULADO ==="
if [ "$FALLOS" -eq 0 ]; then
  echo "ESTADO FINAL: EXITO - Todas las validaciones pasaron correctamente. Despliegue simulado completado."
  exit 0
else
  echo "ESTADO FINAL: FALLO - Se detectaron $FALLOS error(es) en las validaciones."
  exit 1
fi
