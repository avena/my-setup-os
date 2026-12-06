---
name: codebuddy-modern-setup-plan
overview: "Plano de configuração completa: migrar/confirmar models.json do CodeBuddy via 9router, configurar OpenCode/CLIs, registrar no projeto my-setup-os, desabilitar telemetry e instalar Modern Web Guidance. O plano divide o trabalho em fases sequenciais e inclui backup dos states atuais."
todos:
  - id: phase1-codebuddy-confirm
    content: "Confirm CodeBuddy models.json state: 87 modelos via 9router, prefixo alib=Token Plan; verificar docs/codebuddy-models.md e shared/templates/codebuddy/models.json"
    status: completed
  - id: phase2-opencode-config
    content: Configurar OpenCode com MCP 9router (qdrant, providerConnections), registrar skills e MCPs no projeto my-setup-os, atualizar AGENTS.md/CLAUDE.md com Baseline target
    status: completed
  - id: phase3-project-registrar
    content: "Registrar todas as configurações no projeto: docs/codebuddy-models.md, shared/templates/codebuddy/models.json, README.md link, memória .codebuddy/projects/...; garantir que backup/pre-squash-35-commits está preservado"
    status: completed
  - id: phase4-telemetry-desabilitar
    content: Adicionar `export DISABLE_TELEMETRY=1` ao shell profile (~/bashrc ou ~/.zshrc) e validar que variável está ativa
    status: completed
  - id: phase5-modern-web-guidance
    content: "Instalar Modern Web Guidance: `npx modern-web-guidance@latest install` (interativo); opcional: `set-allow-volatile-features` e `set-allow-origin-trials` na raiz do projeto"
    status: completed
---

## Product Overview

Comprehensive setup for CodeBuddy/OpenCode CLI environments, project my-setup-os registration, telemetry disable, and Modern Web Guidance installation.

## Core Features

- Migrate/confirm CodeBuddy models.json via 9router gateway (`http://127.0.0.1:20128/v1/chat/completions`) — 87 models, prefix `alib` = Alibaba Token Plan
- Configure OpenCode and other CLI code environments with registry in my-setup-os
- Persist configuration documentation (docs/, shared/templates/, memory files)
- Desabilitar telemetry via `export DISABLE_TELEMETRY=1` no shell profile
- Instalar Modern Web Guidance CLI (`npx modern-web-guidance@latest install`) e configurar guias modernas de web

## Tech Stack Selection

- **CodeBuddy models**: JSON config + 9router gateway (`http://127.0.0.1:20128/v1/chat/completions`) — 87 models, 8 prefixes (alib 23, nvidia 16, openrouter 14, oc 12, kc 10, cbai 8, mmg 3, cl 1)
- **OpenCode/CLI**: Python + Node.js tools, MCP servers (qdrant, github), skills from repo
- **Telemetry disable**: Shell env variable `DISABLE_TELEMETRY=1` em `~/.bashrc`/`~/.zshrc`
- **Modern Web Guidance**: CLI `npx modern-web-guidance@latest install` — 277 modern web features, guides for CSS, Performance, A11y, Forms, AI client, Accessibility, Keys, etc.

## Implementation Approach

Five sequential phases:

1. **CodeBuddy confirmation** — Verify models.json state, ensure docs/codebuddy-models.md and shared/templates/codebuddy/models.json are current (already done; only need user confirm)
2. **OpenCode/CLI config** — Set up OpenCode with 9router MCP, register skills/MCPs in my-setup-os, create/update AGENTS.md/CLAUDE.md with Baseline target
3. **Project registration** — Ensure docs/codebuddy-models.md, shared/templates/codebuddy/models.json, README.md link, memory files (.codebuddy/projects/...) are present and committed
4. **Telemetry disable** — Add `export DISABLE_TELEMETRY=1` to shell profile (~/.bashrc or ~/.zshrc)
5. **Modern Web Guidance install** — Run `npx modern-web-guidance@latest install` (interactive) and optionally `set-allow-volatile-features` / `set-allow-origin-trials` na raiz do projeto

## Architecture Design

- Repo my-setup-os: cross-platform dotfiles with shared/ configs, docs/ references, scripts/ setup
- CodeBuddy: `~/.codebuddy/models.json` → 9router → provedores (ali = Token Plan Alibaba, nvidia, openrouter, oc, kc, cbai, mmg, cl)
- 9router gateway: porta 20128, já serve `alib/*` models via connection "Token Plan" no banco `~/.9router/db/data.sqlite`
- Modern Web Guidance: habilita guias modernas de browser API, layout, performance, A11y nos agentes

## Directory Structure Summary (affected files)

- `docs/codebuddy-models.md` — referência do models.json via 9Router (já criado)
- `shared/templates/codebuddy/models.json` — cópia versionada dos 87 modelos (já copiada)
- `README.md` — link no índice de docs (já adicionado)
- `~/.codebuddy/projects/home-livre-my-setup-os/memory/reference_codebuddy_models.md` — memória de referência (já salva)
- `~/.codebuddy/projects/home-livre-my-setup-os/memory/MEMORY.md` — índice de memórias (já criado)
- `~/.bashrc` / `~/.zshrc` — para adicionar `export DISABLE_TELEMETRY=1`
- `AGENTS.md` / `CLAUDE.md` (opcional) — configurar Baseline target do projeto

## Key Code Structures (Optional)

- models.json entries: `{"id": "alib/qwen3.8-max", "name": "9router", "url": "http://127.0.0.1:20128/v1/chat/completions", "apiKey": "sk-12e1307bdc90c312-hpj8m3-36c8b677", "maxInputTokens": 1000000}`
- 9router provider map (prefix → baseUrl): alib → https://token-plan.ap-southeast-1.maas.aliyuncs.com/compatible-mode/v1, cbai → codebuddy-intl OAuth, etc.

## Agent Extensions

### Skill

- **design-taste-frontend**
- Purpose: Ensure frontend designs follow modern aesthetic patterns (anti-slop skill). Relevant if any UI is being configured as part of the CodeBuddy/CLI setup.
- Expected outcome: Consistent design language across any frontend components; enforcement of premium design conventions.

### MCP

- **github**
- Purpose: Manage git operations (commit, push) for the my-setup-os repository.
- Expected outcome: All planned changes committed and pushed to origin/main with proper messages.