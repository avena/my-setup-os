# Open Notebook - Setup em Container

Implementação open-source, privada e auto-hospedada do **Google NotebookLM** criada por [@lfnovo](https://github.com/lfnovo/open-notebook).
Suporta múltiplos provedores de IA (OpenAI, Anthropic, Google, Groq, Ollama, 9Router e qualquer endpoint OpenAI-compatible), geração de podcasts com 1 a 4 participantes, anotações inteligentes, busca vetorial e armazenamento local em SurrealDB.

## Portas e Serviços
- **Web UI:** `http://localhost:8502`
- **REST API:** `http://localhost:5055`
- **SurrealDB (Debug local):** `127.0.0.1:8000`

## Pontos Críticos de Atenção
1. **Chave de Criptografia (`OPEN_NOTEBOOK_ENCRYPTION_KEY`):**
   O script gera automaticamente um hash aleatório de 32 bytes (`openssl rand -hex 32`) no `.env`. Essa chave é usada para criptografar as chaves de API dos provedores no banco de dados. **Nunca altere essa chave após o primeiro uso**, senão o sistema não conseguirá descriptografar os provedores configurados.
2. **Filesystem Nativo WSL (ext4):**
   O SurrealDB usa RocksDB para armazenamento de dados em `./surreal_data`. **Nunca rode em `/mnt/c/`**, pois a ponte 9P corrompe o lock de arquivos do RocksDB e degrada a velocidade de busca vetorial. Mantenha em `~/projetos/open-notebook`.
3. **Provedores de IA:**
   Ao acessar `http://localhost:8502`, vá em **Manage → Models** e configure seu provedor favorito (chave de API para nuvem ou a URL local do Ollama/9Router).

## Como Executar

### Do Windows (PowerShell 7 via WSL)
```powershell
pwsh ./projetos/open-notebook/setup-open-notebook.ps1
```

### Do Linux ou WSL nativo (Bash)
```bash
./projetos/open-notebook/setup-open-notebook.sh
```

## Logs e Monitoramento
- Logs de setup: `logs/setup-*.log`
- Acompanhar logs dos containers em tempo real:
  ```bash
  docker compose logs -f open_notebook
  docker compose logs -f surrealdb
  ```
