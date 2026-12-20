#!/bin/bash
# Instalador/sincronizador unificado de skills do my-setup-os.
# Lê shared/skills-catalog.json:
#   - local   -> copia de <repo>/<path> para ~/.agents/skills/<id>
#   - upstream-> instala via install_cmd (npx skills add ...) se faltar
# Depois propaga symlinks para os CLIs de coding agent existentes.
#
# Uso: bash shared/instalar-skills.sh [--check | --dry-run] [--update] [--only a,b]
#   --check    status: [OK] instalada / [FALTA] (exit 1 se faltar alguma)
#   --dry-run  apenas mostra o que faria (não modifica nada)
#   --update   reinstala/atualiza também as upstream já presentes
#   --only     restringe a ids específicos (lista separada por vírgula)
# Idempotente: pode rodar quantas vezes quiser.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CATALOG="$REPO_ROOT/shared/skills-catalog.json"
SKILLS_ROOT="$HOME/.agents/skills"

MODE="install"; DRY_RUN=0; UPDATE=0; ONLY=""

usage() { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
    case "$1" in
        --check)   MODE="check" ;;
        --dry-run) DRY_RUN=1 ;;
        --update)  UPDATE=1 ;;
        --only)    shift; ONLY="${1:-}" ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Opção desconhecida: $1" >&2; usage >&2; exit 2 ;;
    esac
    shift
done

[ -f "$CATALOG" ] || { echo "ERRO: catálogo não encontrado em $CATALOG" >&2; exit 1; }

# Emite linhas: kind<TAB>id<TAB>extra (local: path relativo; upstream: install_cmd)
emit_catalog() {
    if command -v jq >/dev/null 2>&1; then
        jq -r '
            ((.local // [])[] | "local\t\(.id)\t\(.path)"),
            ((.upstream // [])[] | "upstream\t\(.id)\t\(.install_cmd)")
        ' "$CATALOG"
    else
        python3 - "$CATALOG" <<'PY'
import json, sys
d = json.load(open(sys.argv[1], encoding="utf-8"))
for s in d.get("local", []):
    print(f"local\t{s['id']}\t{s['path']}")
for s in d.get("upstream", []):
    print(f"upstream\t{s['id']}\t{s['install_cmd']}")
PY
    fi
}

selected() {
    [ -z "$ONLY" ] && return 0
    [[ ",$ONLY," == *",$1,"* ]]
}

ALL_IDS=()
while IFS=$'\t' read -r kind id extra; do
    [ -z "$id" ] && continue
    selected "$id" || continue
    ALL_IDS+=("$id")
done < <(emit_catalog)

[ "${#ALL_IDS[@]}" -gt 0 ] || { echo "Nenhuma skill selecionada." >&2; exit 1; }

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

installed() { [ -f "$SKILLS_ROOT/$1/SKILL.md" ]; }

# --- modo --check ---------------------------------------------------------
if [ "$MODE" = "check" ]; then
    missing=0
    for id in "${ALL_IDS[@]}"; do
        if installed "$id"; then
            printf '[OK]    instalada  %s\n' "$id"
        else
            printf '[FALTA]            %s\n' "$id"
            missing=$((missing + 1))
        fi
    done
    echo
    echo "Symlinks por CLI:"
    for dir in "${CLI_SKILL_DIRS[@]}"; do
        [ -d "$(dirname "$dir")" ] || continue
        gaps=0
        for id in "${ALL_IDS[@]}"; do
            { [ -L "$dir/$id" ] && [ -r "$dir/$id/SKILL.md" ]; } || gaps=$((gaps + 1))
        done
        if [ "$gaps" -eq 0 ]; then
            printf '  [OK]    %s\n' "$(echo "$dir" | sed "s|$HOME|~|")"
        else
            printf '  [FALTA] %s (%d sem symlink)\n' "$(echo "$dir" | sed "s|$HOME|~|")" "$gaps"
        fi
    done
    [ "$missing" -eq 0 ] || exit 1
    exit 0
fi

# --- instalação -----------------------------------------------------------
echo "=== 1/2 · instalando em $SKILLS_ROOT ==="
while IFS=$'\t' read -r kind id extra; do
    [ -z "$id" ] && continue
    selected "$id" || continue

    if [ "$kind" = "local" ]; then
        src="$REPO_ROOT/$extra"
        [ -f "$src/SKILL.md" ] || { echo "ERRO: fonte local não encontrada em $src/SKILL.md" >&2; exit 1; }
        if [ "$DRY_RUN" = "1" ]; then
            printf '  COPIAR   %-24s %s -> %s\n' "$id" "$extra" "$SKILLS_ROOT/$id"
        else
            mkdir -p "$SKILLS_ROOT/$id"
            cp -a "$src/." "$SKILLS_ROOT/$id/"
            printf '  COPIADO  %-24s (%s)\n' "$id" "$extra"
        fi
        continue
    fi

    if installed "$id" && [ "$UPDATE" = "0" ]; then
        printf '  JÁ TEM   %-24s (use --update para atualizar)\n' "$id"
        continue
    fi
    if [ "$DRY_RUN" = "1" ]; then
        printf '  BAIXAR   %-24s %s\n' "$id" "$extra"
        continue
    fi
    printf '  BAIXANDO %-24s\n' "$id"
    bash -c "$extra"
    if installed "$id"; then
        printf '  OK       %-24s\n' "$id"
    else
        printf '  FALHA    %-24s (SKILL.md não apareceu em %s/%s)\n' "$id" "$SKILLS_ROOT" "$id" >&2
        exit 1
    fi
done < <(emit_catalog)

echo
echo "=== 2/2 · propagando symlinks para os CLIs ==="
for dir in "${CLI_SKILL_DIRS[@]}"; do
    # só mexe em CLIs que já existem na máquina
    [ -d "$(dirname "$dir")" ] || continue
    [ "$DRY_RUN" = "1" ] || mkdir -p "$dir"
    for id in "${ALL_IDS[@]}"; do
        label="$(echo "$dir" | sed "s|$HOME|~|")/$id"
        if [ -e "$dir/$id" ] && [ ! -L "$dir/$id" ]; then
            printf '  PULADO   %s (diretório real)\n' "$label"
            continue
        fi
        if [ "$DRY_RUN" = "1" ]; then
            printf '  SYMLINK  %s -> %s\n' "$label" "$SKILLS_ROOT/$id"
            continue
        fi
        if ! installed "$id"; then
            printf '  PULADO   %s (skill não instalada)\n' "$label"
            continue
        fi
        ln -sfn "$SKILLS_ROOT/$id" "$dir/$id"
        if [ -r "$dir/$id/SKILL.md" ]; then
            printf '  OK       %s\n' "$label"
        else
            printf '  FALHA    %s\n' "$label"
        fi
    done
done

echo
echo "=== pronto ==="
echo "Reinicie os agentes (CodeBuddy/OpenCode) para carregar as skills."
