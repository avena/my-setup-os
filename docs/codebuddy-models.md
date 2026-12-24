# CodeBuddy — modelos customizados via 9Router

Referência do `~/.codebuddy/models.json`: como o CodeBuddy enxerga os modelos, o papel do
gateway local **9Router** e o provedor **Alibaba Token Plan** (último configurado).

Cópia versionada do arquivo ativo (131 modelos): [`shared/templates/codebuddy/models.json`](../shared/templates/codebuddy/models.json).

```text
CodeBuddy ──OpenAI chat/completions──> 9Router 127.0.0.1:20128
                                        ├─ prefixo nvidia/     → NVIDIA NIM
                                        ├─ prefixo openrouter/ → OpenRouter
                                        ├─ prefixo alib/       → Alibaba Token Plan
                                        └─ ... (demais provedores conectados)
```

## 1. Formato do arquivo

- **Linux/WSL:** `~/.codebuddy/models.json` · **Windows:** `%USERPROFILE%\.codebuddy\models.json`
- Cada entrada é um modelo customizado apontando para um endpoint OpenAI-compatível:

```json
{
  "models": [
    {
      "id": "alib/qwen3.8-max",
      "name": "9router",
      "url": "http://127.0.0.1:20128/v1/chat/completions",
      "apiKey": "<chave do gateway 9router>",
      "maxInputTokens": 1000000
    }
  ]
}
```

- `id` = `<prefixo>/<modelo>` — o **prefixo decide o provedor** dentro do 9Router.
- `name` é só o rótulo exibido na UI (aqui, todos `"9router"`).
- `apiKey` é a chave **do gateway local**, não a do provedor final. As chaves upstream
  (OpenRouter, NVIDIA, Token Plan `sk-sp-…`, OAuth do CodeBuddy/Cline/Kilo) ficam no
  9Router (`~/.9router/db/data.sqlite`, tabela `providerConnections`).

## 2. Estado atual (2026-12-23)

**131 modelos**: 20 apontam **direto** para `https://integrate.api.nvidia.com/v1/chat/completions`
(NVIDIA NIM, chave `nvapi-…` do provider `nvidia-nim`) e 111 para o gateway
`http://127.0.0.1:20128/v1/chat/completions` (chave `sk-…` do gateway). Cada id precisa estar
também na lista `availableModels`.

| Destino | Qtd | Detalhe |
|---|---|---|
| **NVIDIA NIM direto** | 20 | ids do catálogo NVIDIA: `nvidia/nemotron-*`, `moonshotai/kimi-k3.1-pro`, `google/gemma-*`, `poolside/laguna-*`, `mistralai/mistral-large-4-1t-a52b`, `stepfun-ai/step-5-preview`, `meta/muse-glimmer-30b`, `bigcode/starcoder2-15b`, `minimaxai/minimax-m3.1-flash`, `z-ai/glm-5.3-flash`, `openai/gpt-oss-120b`, `thinkingmachines/inkling-2-small` |
| `openrouter/` | 41 | gateway → OpenRouter | sufixos `:free` / `:floor` / `:relace` |
| `kc/` | 19 | gateway → Kilo Code | inclui `kc/kilo-auto/free` |
| `alib/` | 18 | gateway → Alibaba Token Plan | `alib/auto`, `deepseek-v4*`, `qwen3.7/3.8/4`, `glm-5.2/5.3/5.4` |
| `oc/` | 12 | gateway → OpenCode | modelos free do ecossistema OpenCode |
| `tokenrouter/` | 9 | gateway → TokenRouter | `deepseek/*`, `kimi-k3*`, `glm-5.3*`, `gemini-3.5/3.6` |
| `cbai/` | 8 | gateway → CodeBuddy intl (OAuth) | caminho normal do CodeBuddy; token renovado pelo 9Router |
| `mmg/` | 3 | gateway → MiniMax (code global) | `MiniMax-M3`, `M3.1-Flash`, `M3.1-Flash-Preview` |
| `cl/` | 1 | gateway → Cline | `cl/cline-free/solar-mini4` |

## 3. Alibaba Token Plan (`alib/`) — último provedor configurado

Conexão openai-compatible registrada no 9Router como **"Token Plan"**:

- **Base URL upstream:** `https://token-plan.ap-southeast-1.maas.aliyuncs.com/compatible-mode/v1`
- **Prefixo:** `alib` · **Modelo padrão:** `qwen4-max-preview` · **Chave:** `sk-sp-…` (no banco do 9Router)
- Chat: `qwen3.7-max/plus`, `qwen3.8-max/flash`, `qwen4-max(-preview)`, `glm-5.2/5.3`,
  `deepseek-v4-pro(-0813)`, `deepseek-v4.1-flash(-1017)`, `deepseek-v4-flash-0731`, `gpt-4o`, `auto`.
- Multimodais também registrados como entradas de chat: `wan2.7-image(-pro)`, `wan3.0-video`,
  `qwen-image-3.0-pro`, `qwen-audio-3.0-tts-plus`, `qwen-audio-3.0-asr-flash`,
  `qwen-audio-3.0-realtime-plus`. **Atenção:** imagem/vídeo/áudio podem exigir endpoints
  próprios do DashScope — a entrada via `chat/completions` só funciona se o backend aceitar.

### Histórico da migração

Antes, os 23 `alib/*` apontavam **direto** para a URL da Alibaba (64 modelos no gateway + 23 diretos).
Em 2026-11-16 foram migrados para o gateway: o 9Router já servia os `alib/*` no `GET /v1/models`,
então bastou trocar `url` e `apiKey` nas 23 entradas → **87/87 no mesmo gateway**.

> Em 23/11/2026 as entradas `alib/*` foram removidas (restaram 62); em 23/12/2026 voltaram
> (18 entradas) junto com a atualização para 131 modelos.

## 4. Uso e manutenção

```bash
# Subir o gateway (repo ~/9router, estado ~/.9router)
~/9router/start.sh            # --status | --restart | --stop

# Conferir o que o gateway serve
curl -s http://127.0.0.1:20128/v1/models -H "Authorization: Bearer <chave>" | jq '.data[].id'

# Sanidade do models.json (contagem por prefixo e URLs)
python3 -c "import json,collections as c; m=json.load(open('$HOME/.codebuddy/models.json'))['models']; \
print(len(m), c.Counter(x['id'].split('/')[0] for x in m), c.Counter(x['url'] for x in m))"

# Restaurar a cópia versionada
cp shared/templates/codebuddy/models.json ~/.codebuddy/models.json
```

### Windows (`%USERPROFILE%\.codebuddy\models.json`)

O arquivo é o **mesmo** do Linux (131 modelos: 20 diretos na NVIDIA NIM + 111 via gateway em
`http://127.0.0.1:20128`).
A ponte até o gateway roda no WSL é um **portproxy** do Windows:

```text
CodeBuddy (Windows) → 127.0.0.1:20128 → portproxy → <IP do WSL>:20128 → 9Router
```

O IP do WSL muda a cada reboot, então o portproxy precisa ser recriado:

```powershell
# PowerShell como Administrador
cd windows\networking
.\forward-9router.ps1          # descobre o IP, recria o portproxy e testa /v1/models
```

Como escuta em `127.0.0.1` (loopback), não precisa de regra de firewall no Windows.

```powershell
# Copiar a versão versionada para o perfil do Windows
New-Item -ItemType Directory -Force "$env:USERPROFILE\.codebuddy" | Out-Null
Copy-Item shared\templates\codebuddy\models.json "$env:USERPROFILE\.codebuddy\models.json" -Force
```

> O `%USERPROFILE%\.codebuddy\models-README.txt` no Windows documenta o mesmo fluxo
> (portproxy, teste, firewall) para consulta sem o repo à mão.

**Adicionar um modelo:** nova entrada com `id = <prefixo>/<modelo>`, `url` e `apiKey` do gateway.
O prefixo precisa existir como conexão no 9Router (inclui `alib` e `tokenrouter`); para um provedor novo, registre a conexão
openai-compatible lá (definindo `prefix` e `baseUrl`) antes de adicionar entradas aqui.

**Adicionar um modelo NVIDIA NIM direto** (exemplo feito em 06/12/2026 com
`thinkingmachines/inkling-2-small`): confirme o id no catálogo
(`curl -H "Authorization: Bearer <nvapi-…>" https://integrate.api.nvidia.com/v1/models`),
adicione a entrada em `models` **e** o id em `availableModels`, com
`url = https://integrate.api.nvidia.com/v1/chat/completions` e a chave do provider `nvidia-nim`
(já declarado em `providers`). Teste com um `POST /v1/chat/completions` mínimo antes de fechar;
a resposta traz `reasoning_content`/`tool_calls` quando o modelo suporta — ajuste
`supportsReasoning`/`supportsToolCall` conforme observar.

> A cópia em `shared/templates/codebuddy/` contém a chave do gateway local (não as chaves
> upstream). A chave NVIDIA (`nvapi-…`) fica **apenas** nos arquivos globais; no template ela
> aparece como placeholder `${NVIDIANIM_API_KEY}`. Se o repo for publicado, troque a chave do
> gateway por placeholder antes.

## Relacionados

- [`docs/qdrant.md`](qdrant.md) — embeddings via o mesmo 9Router (`/v1/embeddings`).
- [`docs/references/projetos-e-ferramentas.md`](references/projetos-e-ferramentas.md) — catálogo de ferramentas (open-notebook etc. usam o gateway).
