# Repositórios de Skills — Referência

Fontes usadas para descobrir e instalar agent skills. Consultar antes de escrever uma skill do zero.

## 1. EverMe SkillHub

- **URL**: https://evermind.ai/skillhub
- **Docs de instalação (para agentes)**: https://everme.evermind.ai/skills/SKILL.md
- **CLI**: `evercli` (npm: `@everme/cli`)
- **Instalação**: `npm install -g @everme/cli`
- **Uso**: `evercli skill install <owner>/<repo>/<skill> --yes --format json`
- **Listar instaladas**: `evercli skill list --format json`
- **Onde instala**: `~/.agents/skills/<nome>` + link em `~/.claude/skills/` (agentes: `claude-code`, `universal`)
- **Score exibido**: Skillbench score (usability / robustness / safety) + stars do repo + licença
- **Observação**: o endpoint `/skills/SKILL.md` é um "meta-skill" — instrui o agente a instalar a skill nomeada na mensagem do usuário. Não requer login.

### Skills instaladas de lá

| Skill | ID | Origem | Repo | Licença |
|---|---|---|---|---|
| `md-to-docx` | `openclaw/skills/md-to-docx` | SkillHub | github.com/openclaw/skills | MIT |
| `word-documents` | `agent0ai/agent-zero/word-documents` | SkillHub | github.com/agent0ai/agent-zero | MIT |

## 2. OpxSkills

- **URL**: https://www.opxskills.com/
- **Catálogo de skills**: https://www.opxskills.com/skills
- **OpxScore**: nota provisória de documentação/detalhe prático/evidência de fonte — **não** é taxa de sucesso medida nem certificação de segurança.
- **Instalação**: cada página de skill traz instruções por CLI (Claude Code, Claude Desktop, outro agente) ou download da pasta.
- **Plugin oficial Anthropic** (usado pela página do `docx`):
  ```bash
  /plugin marketplace add anthropics/skills
  /plugin install document-skills@anthropic-agent-skills
  ```
- **Manual (o que foi feito aqui)**: clone esparso do repo oficial
  ```bash
  git clone --depth 1 --filter=blob:none --sparse https://github.com/anthropics/skills.git
  cd skills && git sparse-checkout set skills/docx
  cp -r skills/docx ~/.agents/skills/docx
  ```

### Skills instaladas de lá

| Skill | Origem | Conteúdo |
|---|---|---|
| `docx` | github.com/anthropics/skills → `skills/docx` | SKILL.md + 61 arquivos (scripts de validação XSD, comentários, tracked changes, templates, schemas OOXML) |

## 3. Skills relacionadas (mesmo diretório OpxSkills)

Ainda **não** instaladas — instalar quando o fluxo pedir:

| Skill | Para quê |
|---|---|
| `pdf` | Ler, preencher, extrair e gerar PDF |
| `pptx` | Gerar/editar apresentações PowerPoint |
| `xlsx` | Criar e analisar planilhas Excel |

Instalação: mesmo plugin (`document-skills@anthropic-agent-skills`) já cobre as quatro.

## 4. Skills de documento instaladas neste sistema

Todas em `~/.agents/skills/` com symlink em cada CLI.

| Skill | Papel no fluxo | Precisa de |
|---|---|---|
| `docx` (Anthropic) | Criar .docx com `docx` (npm); editar .docx via unpack→XML→zip; ler via `pandoc`; tracked changes; comentários; validação XSD | `docx` (npm, global), `pandoc`, `soffice`, `pdftoppm` |
| `md-to-docx` (openclaw) | Converter `.md` → `.docx` com detecção de template; Mermaid → PNG; tipografia chinesa por padrão | `python-docx`, `mmdc` (opcional), Chrome (opcional) |
| `word-documents` (agent-zero) | Fluxo ODT/Writer; ferramentas `document_artifact:create/read/edit` | — (depende de tools do Agent Zero; no nosso fluxo serve como referência de estrutura de conteúdo) |

## 5. Fluxo pretendido (visita técnica → relatório)

```
visita em campo (voz/texto)
  → agente escreve relatório em Markdown  (fonte de verdade, versionável)
  → md-to-docx converte .md → .docx       (ou docx-js da skill docx p/ layout fino)
  → validação: pandoc -t markdown + inspeção visual
```

Regra: **Markdown é o artefato de trabalho**; `.docx` é a saída de entrega. Nunca editar o `.docx` como fonte.

## 6. Fontes da skill `progressive-web-app`

Versão customizada em pt-BR versionada em `.agents/skills/progressive-web-app/SKILL.md` (não sobrescrever com as CLIs abaixo):

- `artubss/SKILLS-CLAUDE-CODE` — PT-BR, Security A: `npx -y skills add artubss/SKILLS-CLAUDE-CODE --skill progressive-web-app --agent claude-code`
- `secondsky/claude-skills` (MCP Market): `npx skillfish add secondsky/claude-skills progressive-web-app`

## 7. Google Gemini DemoLab — design e pesquisa profunda

- **Repo**: https://github.com/google-gemini/demolab · **Licença**: Apache-2.0
- **Instalação** (as 3 skills; `--skill '*'` também funciona, é o único conteúdo do repo):
  ```bash
  npx skills add google-gemini/demolab -g -y --skill deep-research
  npx skills add google-gemini/demolab -g -y --skill gemini-frontend-design
  npx skills add google-gemini/demolab -g -y --skill nano-banana-parallax
  ```
- Alternativa: `npx ctx7 skills install /google-gemini/demolab <skill>`
- **Neste repo**: `bash shared/instalar-skills-demolab-hallmark.sh` (instala + symlink em todos os CLIs)

| Skill | Gatilhos |
|---|---|
| `deep-research` | Pesquisa profunda multi-agente: subagentes paralelos que buscam/analisam de forma independente, verificação de fontes primárias e síntese de relatório citado. Para survey amplo, investigação multi-ângulo, comparação exaustiva — **não** para lookup factual simples. |
| `gemini-frontend-design` | Criar/redesenhar interfaces web com acabamento profissional: layout, cor, tipografia, imagem custom e motion. |
| `nano-banana-parallax` | Microsite de storytelling com parallax 2.5D multi-plano 4K e scroll-driven, usando transparência nativa do Gemini Nano Banana 3. Pipeline de assets em Node + `sharp` (RGBA) + QA de contraste em Playwright. |

**Dependências extras de `nano-banana-parallax`** (só ao usar o pipeline, dentro de
`~/.agents/skills/nano-banana-parallax/scripts/`): Node ≥ 22 (o `package.json` pede 22, a skill
declara 18), `npm install` → `@google/genai`, `sharp`, `playwright` (+ `npx playwright install chromium`).

## 8. Hallmark (Together AI / Nutlope) — design anti-AI-slop

- **Repo**: https://github.com/nutlope/hallmark · **Licença**: MIT
- **Instalação**: `npx skills add nutlope/hallmark -g -y --skill hallmark`
- **Neste repo**: `bash shared/instalar-skills-demolab-hallmark.sh`
- **Gatilhos**: construir/desenhar página ou site novo com cara de "feito", não de "gerado".
  Nunca em design existente, a menos que você chame a skill: `/hallmark redesign <path>`,
  `/hallmark audit <path>` (`argument-hint: "<prompt> | redesign <path> | audit <path>"`).
- **Conteúdo**: `references/themes/` (50 temas), `references/gates.md` (floor/reflex/finish),
  `scripts/sloplint.mjs` (lint estático), `sloplint-render.mjs` (checagens no browser),
  `capture.mjs` + `photos.json` (755 fotos Wikimedia licenciadas), `theme.mjs`, `install.mjs`.
- **Dependência opcional**: `sloplint.mjs` roda com Node puro; `--render` precisa de
  `puppeteer-core` (global ou local) **e** um Chrome/Chromium instalado.

## 9. Catálogo central e instalador unificado

- **Catálogo:** `shared/skills-catalog.json` — seções `local` (versionadas em `.agents/skills/*`, ex. `progressive-web-app`) e `upstream` (`deep-research`, `gemini-frontend-design`, `nano-banana-parallax` de google-gemini/demolab Apache-2.0; `modern-web-guidance` de GoogleChrome/modern-web-guidance Apache-2.0; `hallmark` de nutlope/hallmark MIT), cada upstream com `id`, `repo`, `url`, `license`, `install_cmd`, `category`, `triggers`, `optional_deps`.
- **Instalador:** `bash shared/instalar-skills.sh` — copia locales para `~/.agents/skills/<id>`, instala upstream faltantes via `install_cmd`, recria symlinks nos 13 CLIs.
  - Flags: `--check` (status `[OK] instalada` / `[FALTA]` + symlinks), `--dry-run`, `--update`, `--only id1,id2`.
- **Wrappers legados:** `shared/instalar-skills-pwa.sh` (`--only progressive-web-app`) e `shared/instalar-skills-demolab-hallmark.sh` (`--only` das 4 upstream: demolab + hallmark) delegam ao script unificado.
- **Três locks, papéis diferentes:**
  - `skills-lock.json` (versionado no repo) — lock de projeto das skills instaladas com `npx skills` (fonte de verdade de origem/commit/hash dessas skills; ex. `modern-web-guidance` = `GoogleChrome/modern-web-guidance` @ `9eb7c28`).
  - `~/.agents/.skill-lock.json` (global, não versionado) — lock do CLI `npx skills` para as instalações globais em `~/.agents/skills/`.
  - `shared/skills-catalog.json` (versionado) — catálogo declarativo do setup (local + upstream) lido por `instalar-skills.sh`; não substitui os locks, só declara origem/comando de instalação (`upstream` quando há origem rastreável no `skills-lock.json`, `local` quando a skill é vendorizada no repo).

## 10. Modern Web Guidance (GoogleChrome) — boas práticas de web

- **Repo**: https://github.com/GoogleChrome/modern-web-guidance · **Licença**: Apache-2.0 · **Lock**: `skills-lock.json` @ `9eb7c2884b645e85d6da1731fcaa96f5146f01a6`
- **Instalação**: `npx -y skills@latest add GoogleChrome/modern-web-guidance -g -y --skill modern-web-guidance`
- **Neste repo**: `bash shared/instalar-skills.sh --only modern-web-guidance` (cópia versionada em `.agents/skills/modern-web-guidance/`, 277 guias)
- **Uso**: `npx -y modern-web-guidance@latest search "<query>"` / `retrieve "<id>"` (requer rede; `legacy-scan <path>` só para modernização ampla).
- **Gatilhos**: HTML/CSS e JS client-side — modais/dialogs/popovers, tabelas, dark mode, container queries, anchor positioning, view transitions, scroll-driven animations, forms/validation/autofill, acessibilidade, CWV (LCP/INP/CLS), security/passkeys, web components, built-in AI, WASM. Não dispara em backend/infra/tooling.

---

*Registrado em 2026-11-16 · atualizado em 2026-12-20*
