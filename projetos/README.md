# Projetos Containerizados (WSL / Docker / Finch)

Automações para clonagem e execução de projetos em containers isolados no sistema de arquivos nativo do WSL (`ext4`), evitando problemas de I/O e permissões em `/mnt/c/`.

## Estrutura

- `crawlseo/`: Auditoria e automação SEO (Next.js + Postgres + Worker). Porta padrão `3000`.
- `mission-control/`: Painel de controle de agentes de IA (Next.js + SQLite WAL). Porta padrão `3001`.
- `open-notebook/`: Implementação open-source do Google NotebookLM (Next.js + SurrealDB). Porta padrão `8502` (UI) e `5055` (API).

## Como Executar

### Do Windows (PowerShell 7)
Execute o script `.ps1` do projeto desejado:
```powershell
pwsh ./projetos/crawlseo/setup-crawlseo.ps1
pwsh ./projetos/mission-control/setup-mission-control.ps1
pwsh ./projetos/open-notebook/setup-open-notebook.ps1
```

### Do Linux ou WSL (Bash)
Execute o script `.sh` do projeto desejado:
```bash
./projetos/crawlseo/setup-crawlseo.sh
./projetos/mission-control/setup-mission-control.sh
./projetos/open-notebook/setup-open-notebook.sh
```

## Logs

Todos os logs de configuração e subida de containers são gravados em `logs/setup-YYYYMMDD-HHMMSS.log` dentro da pasta de cada projeto.
