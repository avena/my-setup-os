#!/bin/bash
# Instala/sincroniza a skill progressive-web-app no diretório global
# ~/.agents/skills e propaga por symlink para todos os CLIs de coding agent.
# Fonte versionada: ~/my-setup-os/.agents/skills/progressive-web-app/
#
# Uso: bash ~/my-setup-os/shared/instalar-skills-pwa.sh
# Idempotente: pode rodar quantas vezes quiser.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL="progressive-web-app"
SRC="$REPO_ROOT/.agents/skills/$SKILL"
SKILLS_ROOT="$HOME/.agents/skills"

[ -f "$SRC/SKILL.md" ] || { echo "ERRO: fonte não encontrada em $SRC/SKILL.md"; exit 1; }

echo "=== 1/2 · instalando $SKILL em $SKILLS_ROOT ==="
mkdir -p "$SKILLS_ROOT/$SKILL"
cp "$SRC/SKILL.md" "$SKILLS_ROOT/$SKILL/SKILL.md"
echo ">>> OK: $SKILLS_ROOT/$SKILL/SKILL.md"

echo
echo "=== 2/2 · propagando symlinks para os CLIs ==="
CLI_SKILL_DIRS=(
    "$HOME/.config/opencode/skills"
    "$HOME/.codebuddy/skills"
    "$HOME/.kilo/skills"
    "$HOME/.antigravity/skills"
    "$HOME/.copilot/skills"
    "$HOME/.claude/skills"
    "$HOME/.codex/skills"
    "$HOME/.gemini/skills"
    "$HOME/.qwen/skills"
    "$HOME/.openclaw/skills"
    "$HOME/.cline/skills"
    "$HOME/.cursor/skills"
    "$HOME/.continue/skills"
)

for dir in "${CLI_SKILL_DIRS[@]}"; do
    # só mexe em CLIs que já existem na máquina
    [ -d "$(dirname "$dir")" ] || continue
    mkdir -p "$dir"
    ln -sfn "$SKILLS_ROOT/$SKILL" "$dir/$SKILL"
    if [ -r "$dir/$SKILL/SKILL.md" ]; then
        printf "  OK       %s\n" "$(echo "$dir" | sed "s|$HOME|~|")/$SKILL"
    else
        printf "  FALHA    %s\n" "$(echo "$dir" | sed "s|$HOME|~|")/$SKILL"
    fi
done

echo
echo "=== pronto ==="
echo "Reinicie os agentes (CodeBuddy/OpenCode) para carregar a skill."
