# Удаление русской локализации DeepSeek Harness.
#
# Запуск:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\uninstall.ps1

param(
    [string]$ProfileDir = $env:DSH_PROFILE_DIR
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
& (Join-Path $here 'install-offline.ps1') -ProfileDir $ProfileDir -Action Uninstall
