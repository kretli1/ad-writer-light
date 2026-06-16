#!/usr/bin/env bash
# install.sh — Instala o squad ad-writer-light num projeto Claude Code.
#
# Uso:
#   bash install.sh /caminho/do/projeto-claude-code
#   bash install.sh .   (instala no diretório atual)
#
# O que faz:
#   - Copia o conteúdo deste repo para:
#       <projeto>/squads/ad-writer-light/        (source of truth + paths absolutos)
#       <projeto>/.claude/commands/ad-writer-light/  (skill cache do Claude Code)
#   - Cria as duas pastas se não existirem
#   - NÃO sobrescreve sem confirmação

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

# ────────────────────────────────────────────────────────────
# Parse args
# ────────────────────────────────────────────────────────────
if [ $# -lt 1 ]; then
  echo -e "${RED}ERROR:${NC} Faltou o caminho do projeto Claude Code."
  echo ""
  echo "Uso:"
  echo "  bash install.sh /caminho/do/projeto-claude-code"
  echo "  bash install.sh ."
  exit 1
fi

DEST="$1"
if [ ! -d "$DEST" ]; then
  echo -e "${RED}ERROR:${NC} Diretório de destino não existe: $DEST"
  exit 1
fi

DEST="$(cd "$DEST" && pwd)"
SOURCE="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "========================================"
echo "  Ad Writer LIGHT — Instalação"
echo "========================================"
echo ""
echo -e "${CYAN}Fonte:${NC}  $SOURCE"
echo -e "${CYAN}Destino:${NC} $DEST"
echo ""

# ────────────────────────────────────────────────────────────
# Validate dest looks like a Claude Code project
# ────────────────────────────────────────────────────────────
if [ ! -d "$DEST/.claude" ]; then
  echo -e "${YELLOW}AVISO:${NC} O diretório $DEST não parece ser um projeto Claude Code (sem pasta .claude/)."
  echo "Vou criar a estrutura mesmo assim."
  echo ""
fi

# ────────────────────────────────────────────────────────────
# Target dirs
# ────────────────────────────────────────────────────────────
SQUAD_DIR="$DEST/squads/ad-writer-light"
MIRROR_DIR="$DEST/.claude/commands/ad-writer-light"

# ────────────────────────────────────────────────────────────
# Check for existing install
# ────────────────────────────────────────────────────────────
if [ -d "$SQUAD_DIR" ] || [ -d "$MIRROR_DIR" ]; then
  echo -e "${YELLOW}AVISO:${NC} O squad já parece estar instalado:"
  [ -d "$SQUAD_DIR" ]  && echo "  - $SQUAD_DIR existe"
  [ -d "$MIRROR_DIR" ] && echo "  - $MIRROR_DIR existe"
  echo ""
  read -p "Sobrescrever? (s/N) " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Ss]$ ]]; then
    echo "Cancelado."
    exit 0
  fi
  rm -rf "$SQUAD_DIR" "$MIRROR_DIR"
fi

# ────────────────────────────────────────────────────────────
# Copy
# ────────────────────────────────────────────────────────────
mkdir -p "$SQUAD_DIR" "$MIRROR_DIR"

# What to copy: everything except .git, install.sh, output/, and node_modules
echo -e "${CYAN}Copiando para squads/ad-writer-light/...${NC}"
(cd "$SOURCE" && tar --exclude='./.git' \
                     --exclude='./install.sh' \
                     --exclude='./output/*' \
                     --exclude='./node_modules' \
                     -cf - .) | (cd "$SQUAD_DIR" && tar -xf -)

echo -e "${CYAN}Copiando para .claude/commands/ad-writer-light/...${NC}"
(cd "$SOURCE" && tar --exclude='./.git' \
                     --exclude='./install.sh' \
                     --exclude='./output/*' \
                     --exclude='./input' \
                     --exclude='./frameworks' \
                     --exclude='./templates' \
                     --exclude='./node_modules' \
                     -cf - .) | (cd "$MIRROR_DIR" && tar -xf -)

# Ensure runtime folders exist in the source-of-truth location
mkdir -p "$SQUAD_DIR/input" "$SQUAD_DIR/output"

echo ""
echo -e "${GREEN}✓ Instalado.${NC}"
echo ""
echo "Próximos passos:"
echo "  1. Cole seus anúncios campeões em:"
echo "     $SQUAD_DIR/input/{nicho}/reference-ads.md"
echo ""
echo "  2. Abra o Claude Code dentro de $DEST e digite:"
echo "     /ad-writer-light:agents:ad-writer-light-chief"
echo ""
echo "  3. Escolha um dos 4 modos: *solo-generate / *solo-transmute / *solo-sexy / *solo-aware"
echo ""
