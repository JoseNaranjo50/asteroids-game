#!/bin/bash
# ================================================
# 🔍 Validación de Despliegue Simulado - Deber 4
# ================================================
# Verifica la estructura personal, archivos Markdown
# y disponibilidad de entorno antes de simular el despliegue.
# ================================================

ERRORES=0
AVISOS=0

BASE_DIR="Aguirre-Jair"
SUBCARPETAS=("$BASE_DIR/controladores" "$BASE_DIR/estilos" "$BASE_DIR/servicios")
ARCHIVOS_MD=(
  "$BASE_DIR/controladores/login.md"
  "$BASE_DIR/controladores/verificador.md"
  "$BASE_DIR/estilos/card.md"
  "$BASE_DIR/estilos/plantilla.md"
  "$BASE_DIR/servicios/Apis.md"
  "$BASE_DIR/servicios/autentificador.md"
)

echo "╔════════════════════════════════════════════╗"
echo "║      DESPLIEGUE SIMULADO - VALIDACIÓN      ║"
echo "╚════════════════════════════════════════════╝"
echo ""
echo "Usuario: $(whoami)"
echo "Rama actual: $(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'no-git')"
echo "Fecha UTC: $(date -u +"%d/%m/%Y - %H:%M UTC")"
echo ""

# ──────────────────────────────────────────
# Verificación #1: 3 subcarpetas requeridas
# ──────────────────────────────────────────
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁 Verificación #1: Subcarpetas en $BASE_DIR..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

CARPETAS_OK=0
for dir in "${SUBCARPETAS[@]}"; do
  if [ -d "$dir" ]; then
    echo "  ✅ Carpeta encontrada: $dir"
    CARPETAS_OK=$((CARPETAS_OK + 1))
  else
    echo "  ❌ Falta la carpeta: $dir"
    ERRORES=$((ERRORES + 1))
  fi
done

if [ "$CARPETAS_OK" -eq 3 ]; then
  echo "  → Total de subcarpetas válidas: 3/3."
fi
echo ""

# ──────────────────────────────────────────
# Verificación #2: 6 archivos .md requeridos
# ──────────────────────────────────────────
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📄 Verificación #2: Archivos Markdown (.md)..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ARCHIVOS_OK=0
for archivo in "${ARCHIVOS_MD[@]}"; do
  if [ -f "$archivo" ]; then
    if [ -s "$archivo" ]; then
      echo "  ✅ Archivo encontrado y con contenido: $archivo"
    else
      echo "  ⚠️  Archivo encontrado pero vacío: $archivo"
      AVISOS=$((AVISOS + 1))
    fi
    ARCHIVOS_OK=$((ARCHIVOS_OK + 1))
  else
    echo "  ❌ Falta el archivo: $archivo"
    ERRORES=$((ERRORES + 1))
  fi
done

if [ "$ARCHIVOS_OK" -eq 6 ]; then
  echo "  → Total de archivos .md válidos: 6/6."
fi
echo ""

# ──────────────────────────────────────────
# Verificación #3: Disponibilidad de Bash y acceso
# ──────────────────────────────────────────
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚙️  Verificación #3: Entorno Bash y permisos..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if command -v bash >/dev/null 2>&1; then
  echo "  ✅ Bash disponible: $(bash --version | head -n 1)"
else
  echo "  ❌ Bash no está disponible en el entorno."
  ERRORES=$((ERRORES + 1))
fi

if [ -d "$BASE_DIR" ] && [ -r "$BASE_DIR" ] && [ -x "$BASE_DIR" ]; then
  echo "  ✅ Acceso de lectura/ejecución verificado en '$BASE_DIR'."
else
  echo "  ❌ Sin permisos adecuados sobre '$BASE_DIR'."
  ERRORES=$((ERRORES + 1))
fi

ARCHIVOS_ENV=$(git ls-files "*.env" 2>/dev/null)
if [ -n "$ARCHIVOS_ENV" ]; then
  echo "  ⚠️  Archivos .env rastreados en git detectados:"
  echo "$ARCHIVOS_ENV" | while read -r envfile; do
    echo "     → $envfile"
  done
  AVISOS=$((AVISOS + 1))
else
  echo "  ✅ Sin archivos .env expuestos en el repositorio."
fi
echo ""

# ──────────────────────────────────────────
# Resultado final
# ──────────────────────────────────────────
echo "╔════════════════════════════════════════════╗"
echo "║              RESULTADO FINAL               ║"
echo "╚════════════════════════════════════════════╝"
echo ""
echo "  Errores críticos: $ERRORES"
echo "  Avisos:           $AVISOS"
echo ""

if [ "$ERRORES" -gt 0 ]; then
  echo "  ❌ DESPLIEGUE SIMULADO FALLIDO"
  echo "     Corrige los errores antes de continuar."
  exit 1
else
  if [ "$AVISOS" -gt 0 ]; then
    echo "  ✅ DESPLIEGUE SIMULADO COMPLETADO CON AVISOS"
  else
    echo "  ✅ DESPLIEGUE SIMULADO EXITOSO (100% VALIDADO)"
  fi
  exit 0
fi