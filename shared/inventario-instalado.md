# Inventário do Sistema - Instalações e Skills (Atualizado)

Gerado em: 2026-10-23

## 1. CLIs Principais no PATH

| CLI | Localização | Versão/Status |
|-----|-------------|---------------|
| **kilo** | ~/.kilo/bin/kilo | 159 MB, Mar 4 2026 |
| **opencode** | /home/linuxbrew/.linuxbrew/bin/opencode | via linuxbrew |
| **copilot** | ~/.local/bin/copilot | 142 MB, Mar 26 2026 |
| **agy (Antigravity)** | ~/.local/bin/agy | 224 MB, Oct 22 2026 |
| **kiro-cli** | ~/.local/bin/kiro-cli | Jul 27 2026 |
| **qodercli** | ~/.qoder/bin/qodercli |  |
| **vibe / vibe-acp** | via uv tools | mistral-vibe |
| **kimi / kimi-cli** | via uv tools |  |
| **omni / omnigent** | via uv tools |  |

---

## 2. Pacotes NPM Global (~/.npm-global/bin)

- @google/gemini-cli@0.34.0 (stale - Gemini CLI antigo)
- @qwen-code/qwen-code@0.12.5
- cline@latest
- vibe-cli
- npm-check-updates
- typescript (tsc, tsserver)

---

## 3. Pasta Shared do Projeto

**Localização**: `/home/livre/my-setup-os/shared/`

Conteúdo atual:
- .gitconfig
- .gitconfig.template  
- .gitignore_global
- README.md
- inventario-instalado.md (atualizado)
- reconstruir-ambiente.md (atualizado)
- instalar-skills-mattpocock.sh (atualizado com security-audit)
- instalar-skills-novo-projeto.sh (novo - script para novos projetos)
- setup-mcps.sh (gerenciador e instalador de perfis MCP para OpenCode)
- templates/novo-projeto/ (templates skills-lock.json e opencode.jsonc)
- templates/mcp/ (perfis de servidores MCP: web, backend, scraping, productivity, full e .env.mcp.example)
- skills/ (novas skills registradas: bootstrap-5-overview, prompt-optimizer, data-scraper-agent, notebooklm-skill, postgres-best-practices, frontend-design)

---

## 4. Skills GSD (em ~/.config/opencode/skills/)

Total: ~31 skills

- gsd-add-tests
- gsd-ai-integration-phase
- gsd-audit-fix
- gsd-audit-milestone
- gsd-audit-uat
- gsd-autonomous
- gsd-capture
- gsd-cleanup
- gsd-code-review
- gsd-complete-milestone
- gsd-config
- gsd-debug
- gsd-discuss-phase
- gsd-docs-update
- gsd-eval-review
- gsd-execute-phase
- gsd-explore
- gsd-extract-learnings
- gsd-fast
- gsd-forensics
- gsd-graphify
- gsd-health
- gsd-help
- gsd-import
- gsd-inbox
- gsd-ingest-docs
- gsd-manager
- gsd-map-codebase
- gsd-mempalace-capture
- gsd-mempalace-recall
- gsd-milestone-summary
- gsd-mvp-phase
- gsd-new-milestone
- gsd-new-project
- gsd-next
- gsd-ns-context
- gsd-ns-ideate
- gsd-ns-manage
- gsd-ns-project
- gsd-ns-review
- gsd-ns-workflow
- gsd-onboard
- gsd-pause-work
- gsd-phase
- gsd-plan-phase
- gsd-plan-review-convergence
- gsd-pr-branch
- gsd-profile-user
- gsd-progress
- gsd-quick-batch
- gsd-quick
- gsd-resume-work
- gsd-review-backlog
- gsd-review
- gsd-secure-phase
- gsd-settings
- gsd-ship
- gsd-sketch
- gsd-spec-phase
- gsd-spike
- gsd-stats
- gsd-surface
- gsd-thread
- gsd-ui-phase
- gsd-ui-review
- gsd-ultraplan-phase
- gsd-undo
- gsd-update
- gsd-validate-phase
- gsd-verify-work
- gsd-workspace
- gsd-workstreams

---

## 5. Skills Matt Pocock (instaladas em ~/.opencode/skills/)

Copiadas de: https://github.com/mattpocock/skills

### engineering/
- ask-matt
- code-review
- codebase-design
- diagnosing-bugs
- domain-modeling
- grill-with-docs
- implement
- implement-spec
- improve-codebase-architecture
- pr
- prototype
- research
- retro
- setup-matt-pocock-skills
- to-spec
- to-tickets
- triage
- tdd
- wayfinder
- wizard

### productivity/
- grilling
- grill-me
- handoff
- teach
- to-questionnaire
- wait-what
- writing-for-agents

### misc/
- git-guardrails-claude-code
- migrate-to-shoehorn
- scaffold-exercises
- setup-pre-commit

### find-skills
- Aponta para ~/.agents/skills/find-skills (link simbólico)

---

## 6. Skills Novos (do system-update - OpenCode)

- code-review
- codebase-design
- diagnosing-bugs
- domain-modeling
- git-guardrails-claude-code
- grilling
- migrate-to-shoehorn
- pr
- prototype
- research
- scaffold-exercises
- setup-pre-commit
- tdd
- wizard
- writing-for-agents

---

## 7. Skill de Auditoria de Segurança: security-audit (Cloudflare)

- **Repositório**: https://github.com/cloudflare/security-audit-skill
- **Instalação Global**: `~/.agents/skills/security-audit` (e links em todos os CLIs)
- **Instalação em novos projetos**: `bash /home/livre/my-setup-os/shared/instalar-skills-novo-projeto.sh` ou alias `skills-novo-projeto`
- **Comando manual via Skills CLI**:
  - Global: `npx skills add https://github.com/cloudflare/security-audit-skill --skill security-audit --global`
  - Projeto: `npx skills add https://github.com/cloudflare/security-audit-skill --skill security-audit`
- **O que faz**:
  Orquestra subagentes isolados em 6 fases estruturadas:
  1. Reconnaissance (mapeamento de arquitetura, limites de confiança, ledger de cobertura)
  2. Coverage-led hunting (atribuição de caçadores isolados para unidades do ledger)
  3. Candidate validation (verificador independente tenta refutar cada vulnerabilidade)
  4. Structured output (relatório estruturado em findings.json validado por report-schema.json)
  5. Independent record verification (verificação independente de claims de código)
  6. Target-neutral reporting (REPORT.md, FINDINGS-DETAIL.md, NEEDS-VALIDATION.md)
- **Frases de ativação no agente**:
  - `security audit this codebase`
  - `find security vulnerabilities in ./src`
  - `do a security review, output to ~/audits/meu-projeto`

---

## 8. Skill & Plugin: Elephant-Goldfish Model / EGM (Google)

- **Repositório**: https://github.com/google/elephant-goldfish-model
- **Conceito**: "Design with an elephant. Review with a goldfish."
  - **Elephant**: Agente com contexto profundo explora o problema e redige a especificação.
  - **Goldfish**: Subagentes novos, isolados e com contexto zero examinam o rascunho sem viés prévio para encontrar suposições ocultas e falhas.
  - **Você**: Decide os trade-offs e aprova o design.
- **Instalação Global**:
  - Plugin Antigravity (agy): `agy plugin install https://github.com/google/elephant-goldfish-model` (instalado em `~/.gemini/config/plugins/egm`)
  - Skills CLI: `npx skills add https://github.com/google/elephant-goldfish-model --skill '*' --global -y`
  - Links criados para todos os CLIs do sistema (OpenCode, Kilo, Antigravity, Copilot, Claude, Codex, Gemini, Qwen, OpenClaw)
- **Skills Incluídas (7 skills)**:
  1. `egm-brainstorm`: Exploração interativa de ideias e geração de `concepts_brief.md`.
  2. `egm-draft`: Redação da especificação de design seção por seção (`design_draft.md`).
  3. `egm-review`: Protocolo de revisão adversarial em 5 fases com subagentes goldfish.
  4. `egm-resolve`: Resolução e checkpoints de conciliação de correções.
  5. `egm-review-loop`: Loop multi-agente de auditoria contra padrões qualitativos.
  6. `egm-drift-report`: Detecção de drift entre documentos de arquitetura e código fonte.
  7. `egm-bootstrap`: Criação/atualização de documentação em sub-árvores do repositório.
- **Comandos no Agent**:
  - `/egm:egm-brainstorm` ou `egm-brainstorm <ideia>`
  - `/egm:egm-draft`
  - `/egm:egm-review design_draft.md`
  - `/egm:egm-resolve`
  - `/egm:egm-drift-report`

---

## 9. Pastas de Configuração Principais

| Pasta | Descrição |
|-------|-----------|
| ~/.opencode/ | Config OpenCode (só tem plan/ agora com skills) |
| ~/.gemini/ | Config Gemini (tem antigravity-cli backup) |
| ~/.gemini/antigravity-cli/ | Antigravity/AGY IDE server |
| ~/.gsd/ | Config GSD (defaults.json) |
| ~/.openclaw/ | OpenClaw skills (original) |
| ~/.config/opencode/ | OpenCode config completo com skills/plugins |
| ~/.local/bin/ | Binários instalados pelo usuário |
| ~/.kilo/bin/ | Kilo Code |
| ~/.npm-global/bin/ | NPM global packages |
| ~/.qoder/ | Qoder CLI |

---

## 10. O que NÃO está instalado / Pendente

- [ ] `/srv/shared` - não pode criar sem sudo/root
- [ ] Skills Matt Pocock: `in-progress/` e `deprecated/` (não copiados ainda)
- [ ] Atualizações de versão: kilo, opencode, agy
- [ ] Reinstalação do @google/gemini-cli (versão atual é antiga)

---

## 11. Histórico de Instalações (de pacotes-instalados.log)

- Sistema base: Ubuntu 24.04 (WSL2)
- Node.js via nvm: v24.14.0
- Bun, uv, rust/cargo disponíveis
- Docker instalado
- WSL utilities (wslu, wsl-pro-service)

---

## 12. Servidores MCP e Novas Agent Skills (Adicionado em 2026-11-01)

- **Catálogo de Referência**: `docs/mcp-catalog.md` (37 servidores MCP + 6 skills com comandos, envs e exemplos de prompts).
- **Gerenciador / Instalador**: `shared/setup-mcps.sh`
  - Sintaxe: `bash shared/setup-mcps.sh [status|check-syntax|init-env|profiles|apply <perfil>]`
- **Perfis de MCP em `shared/templates/mcp/`**:
  - `mcp-web.jsonc` (Chrome DevTools, Playwright, React, Proxyman, Netlify)
  - `mcp-backend.jsonc` (Neon Postgres, MySQL, Laravel Codebase, Laravel Companion)
  - `mcp-scraping.jsonc` (Open Crawler, Google Search, HasData, Yahoo Finance)
  - `mcp-productivity.jsonc` (GitHub, Notion, Todoist, Atlassian, Evernote, Obsidian, NotebookLM)
  - `mcp-full.jsonc` (todos os 30+ servidores catalogados, exceto os de CAD/GIS/3D)
  - `mcp-cad-gis-3d.jsonc` (Blender + FreeCAD + QGIS — **só por projeto**, `enabled: false`)
  - `.env.mcp.example` (template de credenciais e tokens)
- **Novas Skills Registradas em `shared/skills/` e `~/.config/opencode/skills/`**:
  - `bootstrap-5-overview`: Setup e layout responsivo com Bootstrap 5.3.
  - `prompt-optimizer`: Refinador de prompts em 5 etapas para tarefas de engenharia de software.
  - `data-scraper-agent`: Pipelines resilientes de coleta com proteção contra prompt injection.
  - `notebooklm-skill`: Pesquisa fundamentada e discovery de cadernos no Google NotebookLM.
  - `postgres-best-practices`: Melhores práticas Supabase/PostgreSQL (índices, RLS, queries limpas).
  - `frontend-design`: Design de interfaces distintas de produção sem vícios de IA.

---

## 13. Skills de Documentos (Adicionado em 2026-11-16)

Fontes registradas em `shared/repositorios-de-skills.md`. Instaladas em `~/.agents/skills/` e linkadas em todos os 13 CLIs.

| Skill | Origem | Instalação | Precisa de |
|---|---|---|---|
| `docx` | github.com/anthropics/skills → `skills/docx` (via OpxSkills) | clone esparso + cópia | `docx` npm global, `pandoc`, `soffice`, `pdftoppm` |
| `md-to-docx` | `openclaw/skills/md-to-docx` (via SkillHub/EverMe) | `evercli skill install` | `python-docx` |
| `word-documents` | `agent0ai/agent-zero/word-documents` (via SkillHub/EverMe) | `evercli skill install` | — |

- **Repositórios de referência**: https://evermind.ai/skillhub · https://www.opxskills.com/
- **Script de reinstalação**: `bash shared/instalar-skills-documentos.sh`
- **CLIs linkadas**: opencode, codebuddy, kilo, antigravity, copilot, claude, codex, gemini, qwen, openclaw, cline, cursor, continue
- **Patch local**: `shared/patch-md-to-docx.md` — corrige texto formatado duplicado e adiciona nível de tópico aos títulos. Reaplicar após update da skill.
- **Pendente**: LibreOffice (`soffice`) não instalado — sem validação visual/PDF e sem conversão de templates `.doc`
- **Testado**: geração de `.docx` via `md-to-docx` e via `docx` (docx-js) em CodeBuddy e OpenCode

---

## 14. Skill Progressive Web App (Adicionado em 2026-12-19)

Skill customizada em pt-BR para implementar PWAs completas.

- **Nome:** `progressive-web-app`
- **Categoria:** Mobile / Web Development / Frontend / Offline-First
- **Gatilhos:** PWA, service worker, manifest, Workbox, offline, instalar app, push notifications (VAPID)
- **Fontes/Referências:** `artubss/SKILLS-CLAUDE-CODE` (PT-BR, Security A) e `secondsky/claude-skills` (MCP Market)
- **Caminho instalado (global):** `~/.agents/skills/progressive-web-app/SKILL.md`
- **Caminho versionado no MySetupOS:** `.agents/skills/progressive-web-app/SKILL.md`
- **Symlinks:** `~/.codebuddy/skills/progressive-web-app`, `~/.config/opencode/skills/progressive-web-app` (e demais CLIs existentes)
- **Script de reinstalação:** `bash shared/instalar-skills.sh` (wrapper legado: `bash shared/instalar-skills-pwa.sh`)

---

## 15. Skills de Design e Pesquisa — DemoLab + Hallmark (Adicionado em 2026-12-20)

Fontes e comandos: `shared/repositorios-de-skills.md` § 7 e § 8. Instaladas via `npx skills add -g`
(dono canônico `~/.agents/skills/`) e linkadas nos 13 CLIs existentes.

| Skill | Origem (licença) | Gatilho curto | Precisa de |
|---|---|---|---|
| `deep-research` | google-gemini/demolab (Apache-2.0) | pesquisa multi-agente com fontes citadas | — |
| `gemini-frontend-design` | google-gemini/demolab (Apache-2.0) | criar/redesenhar UI web polida | — |
| `nano-banana-parallax` | google-gemini/demolab (Apache-2.0) | parallax 2.5D 4K scroll-driven | Node ≥ 22, `npm install` em `scripts/` (`@google/genai`, `sharp`, `playwright` + chromium) |
| `hallmark` | nutlope/hallmark (MIT) | `/hallmark redesign <path>`, `/hallmark audit <path>` | Node 18+; `puppeteer-core` + Chrome **só** para `sloplint --render` |

- **Caminho instalado (global):** `~/.agents/skills/<skill>/SKILL.md`
- **Symlinks:** `~/.codebuddy/skills/`, `~/.config/opencode/skills/` (e demais CLIs existentes)
- **Script de reinstalação:** `bash shared/instalar-skills.sh` (catálogo `shared/skills-catalog.json`; wrappers: `bash shared/instalar-skills-demolab-hallmark.sh` / `bash shared/instalar-skills-pwa.sh`)
- **Estado das deps nesta máquina (2026-12-20):** Node 24.14 ✓; `puppeteer-core`, Chrome/Chromium e
  os módulos de `nano-banana-parallax/scripts` **não** instalados — instalar sob demanda, no primeiro uso.
  `sloplint.mjs` (modo estático) roda com Node puro, sem nada extra.

---

## 16. Skill Modern Web Guidance (Adicionado em 2026-12-20)

- **Nome:** `modern-web-guidance` — **Origem:** GoogleChrome/modern-web-guidance (Apache-2.0), commit `9eb7c28` em `skills-lock.json`
- **Categoria:** Web Development / Frontend / Best Practices (HTML/CSS/JS)
- **Gatilhos:** tarefas de HTML/CSS e JS client-side (modais/dialogs/popovers, tabelas, dark mode, container queries, anchor positioning, view transitions, scroll-driven animations, forms/validation/autofill, acessibilidade, CWV, security/passkeys, web components, built-in AI, WASM). Não dispara em backend/infra/tooling.
- **Cópia versionada:** `.agents/skills/modern-web-guidance/` (SKILL.md + 277 guias) · **Global:** `~/.agents/skills/modern-web-guidance/` · **Symlinks:** 13 CLIs (inclui CodeBuddy e OpenCode)
- **Instalação:** `bash shared/instalar-skills.sh --only modern-web-guidance` (entrada `upstream` em `shared/skills-catalog.json`)
- **Relação dos locks:** `skills-lock.json` (repo) = lock de projeto/origem; `~/.agents/.skill-lock.json` = lock global do CLI `npx skills`; `shared/skills-catalog.json` = catálogo declarativo do setup.

---

*Este arquivo pode ser usado para reconstruir o ambiente em novas instalações/WSL/containers*