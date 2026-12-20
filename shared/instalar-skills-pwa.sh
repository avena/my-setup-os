#!/bin/bash
# Wrapper legado: instala/sincroniza apenas a skill progressive-web-app.
# Equivale a: bash shared/instalar-skills.sh --only progressive-web-app "$@"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$SCRIPT_DIR/instalar-skills.sh" --only progressive-web-app "$@"
