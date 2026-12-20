#!/bin/bash
# Wrapper legado: instala/sincroniza apenas deep-research, gemini-frontend-design,
# nano-banana-parallax (google-gemini/demolab) e hallmark (nutlope/hallmark).
# Equivale a: bash shared/instalar-skills.sh --only deep-research,gemini-frontend-design,nano-banana-parallax,hallmark "$@"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$SCRIPT_DIR/instalar-skills.sh" \
    --only deep-research,gemini-frontend-design,nano-banana-parallax,hallmark "$@"
