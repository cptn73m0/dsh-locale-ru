# Ручная установка русской локализации DeepSeek Harness.
#
# Запуск из распакованного архива:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1

param(
    [string]$ProfileDir = $env:DSH_PROFILE_DIR
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
& (Join-Path $here 'install-offline.ps1') -PackDir $here -ProfileDir $ProfileDir -Action Install
