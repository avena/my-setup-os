#Requires -Version 7.0
[CmdletBinding()]
param(
    [string]$Distro = "",
    [string]$WslCommand = ""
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

# 1. Detecta engine de container do WSL (wslc prioritario, fallback para wsl)
$wslBin = if ($WslCommand) {
    $WslCommand
} elseif (Get-Command "wslc" -ErrorAction SilentlyContinue) {
    "wslc"
} elseif (Get-Command "wsl" -ErrorAction SilentlyContinue) {
    "wsl"
} else {
    Write-Error "Nem 'wslc' nem 'wsl' foram encontrados no Windows."
    Stop-Transcript | Out-Null
    exit 1
}

Write-Host "Ferramenta WSL selecionada: $wslBin" -ForegroundColor Yellow

# 2. Converte caminho do script bash para formato Linux dentro do WSL usando wslpath dinâmico
$bashScriptWin = Join-Path $scriptDir "setup-mission-control.sh"
$distroParams = if ($Distro) { @("-d", $Distro) } else { @() }

$bashScriptWsl = (& $wslBin @distroParams wslpath -u "$bashScriptWin" 2>$null)
if (-not $bashScriptWsl) {
    $drive = $bashScriptWin.Substring(0, 1).ToLower()
    $rest = ($bashScriptWin.Substring(2) -replace "\\", "/")
    $bashScriptWsl = "/mnt/$drive$rest"
} else {
    $bashScriptWsl = $bashScriptWsl.Trim()
}

# 3. Monta comando e dispara no WSL nativo
Write-Host "Invocando setup no filesystem nativo do WSL (ext4)..." -ForegroundColor Yellow
$wslCmd = "chmod +x '$bashScriptWsl' && bash '$bashScriptWsl'"

if ($Distro) {
    & $wslBin -d $Distro -e bash -lic "$wslCmd"
} else {
    & $wslBin -e bash -lic "$wslCmd"
}

Write-Host "`nProcesso concluido. Acesso local: http://localhost:3001" -ForegroundColor Green
Stop-Transcript | Out-Null
