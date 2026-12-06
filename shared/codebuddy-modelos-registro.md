# Registro — CodeBuddy `models.json`

**Gerado em:** 23/11/2026 18:08:42 (20261123_180842)
**Origem:** configuração definitiva aplicada aos arquivos globais do usuário.

## Arquivos globais gravados (chave literal da NVIDIANIM_API_KEY, não versionados)

| Caminho | Status | Modelos | Chave NIM |
|---|---|---:|---|
| `/mnt/c/Users/randomacesso/.codebuddy/models.json` (Windows host) | OK | 62 | nvapi-rV... |
| `/home/livre/.codebuddy/models.json` (Linux/WSL) | OK | 62 | nvapi-rV... |

> A chave real (`nvapi-...`) foi lida de `/home/livre/calculos-agronomicos/.env` e gravada **somente** nestes dois arquivos globais locais, nunca em repositório Git. Ambos foram validados com `python3 -m json.tool`.

## Backups com timestamp (`.bak.YYYYMMDD_HHMMSS`)

- `/mnt/c/Users/randomacesso/.codebuddy/models.json.bak.20261123_180842`
- `/home/livre/.codebuddy/models.json.bak.20261123_180842`

## Conteúdo do template (este arquivo)

`shared/templates/codebuddy/models.json` espelha a estrutura dos arquivos globais, mas com a chave da NVIDIA NIM como **placeholder** `$_{NVIDIANIM_API_KEY}` (zero segredo versionado).

- Modelos totais: **62** (todos únicos, sem IDs duplicadas)
- NVIDIA NIM diretos (chave `nvapi-`, `integrate.api.nvidia.com`): **14**
- 9router/OpenRouter (`127.0.0.1:20128`, chave `sk-...`): **48**
- `availableModels` == ids dos modelos: **62**
- URLs puras (sem `[url](url)`, sem `/chat/completions/chat/completions`): OK
- Sem marcadores `__INJETAR_...` / `{...}` / `${...}` restantes: OK

## Modelos NVIDIA NIM diretos (14)

- nvidia/nemotron-3.5-lightning-30b-a3b
- nvidia/nemotron-3.5-super-vl-120b-a12b
- nvidia/nemotron-3-ultra-550b-a55b
- nvidia/nemotron-3-nano-omni-30b-a3b-reasoning
- nvidia/nemotron-3.5-bolt-e4b
- moonshotai/kimi-k3.1-pro
- mistralai/mistral-large-4-1t-a52b
- stepfun-ai/step-5-preview
- poolside/laguna-xs-2.1
- google/gemma-4-31b-it
- google/gemma-3-12b-it
- google/gemma-3-4b-it
- meta/muse-glimmer-30b
- bigcode/starcoder2-15b

## Verificações finais (todas OK)

- [x] JSON válido (`python3 -m json.tool`) — ambos os globais
- [x] 62 modelos, sem duplicatas
- [x] 14 NIM diretos + 48 router
- [x] Chave literal `nvapi-...` apenas nos globais (não versionados)
- [x] Zero vazamento: `git grep nvapi-` limpo no repo `calculos-agronomicos`
- [x] `.env` ignorado pelo Git (`git check-ignore .env`)
- [x] Template sem chave real (apenas placeholder)

---

*Este registro é apenas documentação de estado. Não contém credenciais reais.*
