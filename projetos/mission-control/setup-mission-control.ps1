#Requires -Version 7.0
[CmdletBinding()]
param(
    [string]$Distro = ""
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$logsDir = Join-Path $scriptDir "logs"
if (-not (Test-Path $logsDir)) {
    New-Item -ItemType Directory -Path $logsDir -Force | Out-Null
}

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$logFile = Join-Path $logsDir "setup-windows-$timestamp.log"

Start-Transcript -Path $logFile -Append | Out-Null
Write-Host "=== [Mission Control Windows -> WSL Container Bridge] ===" -ForegroundColor Cyan
Write-Host "Log gravado em: $logFile"

# 1. Verifica disponibilidade do WSL
if (-not (Get-Command "wsl" -ErrorAction SilentlyContinue)) {
    Write-Error "WSL nao encontrado no Windows. Instale com 'wsl --install'."
    Stop-Transcript | Out-Null
    exit 1
}

# 2. Converte caminho do script bash para formato Linux dentro do WSL
# ponytail: mapeia caminho Windows para /mnt/c/... apenas para localizar o script orquestrador
$bashScriptWin = Join-Path $scriptDir "setup-mission-control.sh"
$bashScriptWsl = ($bashScriptWin -replace "\\", "/").Replace("C:", "/mnt/c").Replace("c:", "/mnt/c")

# 3. Monta comando wsl
$distroArg = if ($Distro) { "-d $Distro" } else { "" }

Write-Host "Invocando setup no filesystem nativo do WSL (ext4)..." -ForegroundColor Yellow
$wslCmd = "chmod +x '$bashScriptWsl' && bash '$bashScriptWsl'"

if ($Distro) {
    wsl -d $Distro -e bash -lic "$wslCmd"
} else {
    wsl -e bash -lic "$wslCmd"
}

Write-Host "`nProcesso concluido. Acesso local: http://localhost:3001" -ForegroundColor Green
Stop-Transcript | Out-Null
