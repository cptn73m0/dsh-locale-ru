# Установка/удаление русской локализации DeepSeek Harness (Windows).
#
# DSH 0.2.2 ставит пакеты в <install>.asar.unpacked/dsh/node_modules, поэтому
# пакет ставится туда: профиль найдёт его через dependency в
# %USERPROFILE%\.dsh\profiles\desktop\package.json. Обе операции идемпотентны:
# установку можно повторять поверх прошлой версии, удаление — запускать дважды.
#
# Параметры:
#   -Action Install   (по умолчанию) скопировать пакет и подключить к профилю
#   -Action Uninstall убрать dependency, строку патча и каталог пакета

param(
    [string]$ProfileDir = $env:DSH_PROFILE_DIR,
    [string]$PackDir = $PSScriptRoot,
    [ValidateSet('Install', 'Uninstall')]
    [string]$Action = 'Install',
    [switch]$Quiet
)

$ErrorActionPreference = 'Stop'

function Say([string]$Text) { if (-not $Quiet) { Write-Host $Text -ForegroundColor Cyan } }

$utf8 = New-Object System.Text.UTF8Encoding($false)
$installRoot = Join-Path $env:LOCALAPPDATA 'Programs\DeepSeek Harness\resources\app.asar.unpacked\dsh\node_modules\@deepseek-ai'
if (-not (Test-Path $installRoot)) {
    throw "Не найдена установка DeepSeek Harness: $installRoot"
}
$target = Join-Path $installRoot 'dsh-locale-ru'

if (-not $ProfileDir) {
    $ProfileDir = Join-Path $env:USERPROFILE '.dsh\profiles\desktop'
}
$manifestPath = Join-Path $ProfileDir 'package.json'
$patchPath = Join-Path $ProfileDir 'cordis.patch.yml'

function Remove-PatchRow([string]$Path) {
    if (-not (Test-Path $Path)) { return }
    $txt = Get-Content $Path -Raw
    $txt = [regex]::Replace($txt, "(?ms)^- insert:\r?\n    - id: locale-ru\r?\n      name: dsh-locale-ru\r?\n?", "")
    $content = @($txt -split "`r?`n" | Where-Object { $_.Trim() -ne '' -and -not $_.TrimStart().StartsWith('#') })
    if ($content.Count -eq 0) { $txt = "[]`r`n" }
    [System.IO.File]::WriteAllText($Path, $txt, $utf8)
}

if ($Action -eq 'Uninstall') {
    if (Test-Path $manifestPath) {
        $pj = Get-Content $manifestPath -Raw | ConvertFrom-Json
        if ($null -ne $pj.dependencies) { $pj.dependencies.PSObject.Properties.Remove('dsh-locale-ru') }
        [System.IO.File]::WriteAllText($manifestPath, ($pj | ConvertTo-Json -Depth 20), $utf8)
    }
    Remove-PatchRow $patchPath
    if (Test-Path $target) { Remove-Item $target -Recurse -Force }
    Say 'Пакет удалён. Перезапустите DeepSeek Harness.'
    exit 0
}

if (-not (Test-Path (Join-Path $ProfileDir 'package.json'))) {
    throw "Не найден профиль Desktop: $ProfileDir. Запустите DeepSeek Harness один раз и повторите установку."
}

$pack = (Resolve-Path $PackDir).Path
if (-not (Test-Path (Join-Path $pack 'lib\client.js'))) {
    throw "В папке пакета нет lib\client.js: $pack"
}

Say "Копирую пакет в установку DSH: $target"
if (Test-Path $target) { Remove-Item $target -Recurse -Force }
New-Item -ItemType Directory -Force -Path $target | Out-Null
foreach ($item in @('package.json', 'README.md')) {
    $src = Join-Path $pack $item
    if (Test-Path $src) { Copy-Item $src (Join-Path $target $item) -Force }
}
foreach ($item in @('lib', 'locale')) {
    $src = Join-Path $pack $item
    if (Test-Path $src) { Copy-Item $src (Join-Path $target $item) -Recurse -Force }
}

Say 'Подключаю пакет к профилю.'
Copy-Item $manifestPath "$manifestPath.bak-locale-ru" -Force
$pj = Get-Content $manifestPath -Raw | ConvertFrom-Json
if ($null -eq $pj.dependencies) {
    $pj | Add-Member -MemberType NoteProperty -Name dependencies -Value ([pscustomobject]@{}) -Force
}
$pj.dependencies | Add-Member -MemberType NoteProperty -Name 'dsh-locale-ru' -Value $target -Force
[System.IO.File]::WriteAllText($manifestPath, ($pj | ConvertTo-Json -Depth 20), $utf8)

if (Test-Path $patchPath) {
    $txt = Get-Content $patchPath -Raw
    if ($txt -notmatch 'name:\s*"?dsh-locale-ru') {
        $txt = $txt.TrimEnd() + "`r`n- insert:`r`n    - id: locale-ru`r`n      name: dsh-locale-ru`r`n"
        [System.IO.File]::WriteAllText($patchPath, $txt, $utf8)
    }
}

if (-not $Quiet) {
    Write-Host ''
    Write-Host 'Готово. Перезапустите DeepSeek Harness.' -ForegroundColor Green
}
