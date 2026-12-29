#Requires -Version 5.1
<#
.SYNOPSIS
Applies the matching preset to a configured, closed portable installation.
.EXAMPLE
.\scripts\Restore-Preset.ps1 -InstallDir .\Tequila-0.7.2 -IncludeBindings -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string]$InstallDir,
    [switch]$IncludeBindings
)

$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath $InstallDir).FullName
$packages = @('tequila', 'vodka' | Where-Object {
    (Test-Path -LiteralPath (Join-Path $root "$_-launcher.exe") -PathType Leaf) -and
    (Test-Path -LiteralPath (Join-Path $root "$_.exe") -PathType Leaf)
})
if ($packages.Count -ne 1) {
    throw 'Select one package folder containing its launcher and runtime.'
}
$name = $packages[0]
$preset = Join-Path (Split-Path -Parent $PSScriptRoot) "presets\$name"
$configPath = Join-Path $root 'launcher-config.json'
if (!(Test-Path -LiteralPath $configPath -PathType Leaf)) {
    throw 'Configure the portable launcher first, then close it.'
}
$config = Get-Content -LiteralPath $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
if (!$config.paths -or !$config.launch) {
    throw 'Expected paths and launch sections in launcher-config.json.'
}

# Never follow a stale absolute path to another installation.
$expected = @{ dataDir = 'data'; larpExe = "$name.exe" }
if ($IncludeBindings) { $expected.bindings = 'data\bindings.ini' }
foreach ($key in $expected.Keys) {
    $value = $config.paths.$key
    if ([string]::IsNullOrWhiteSpace($value)) { continue }
    $path = if ([IO.Path]::IsPathRooted($value)) { $value } else { Join-Path $root $value }
    if ([IO.Path]::GetFullPath($path).TrimEnd('\') -ne (Join-Path $root $expected[$key])) {
        throw "Check paths.$key in the launcher. Expected $($expected[$key]) under $root."
    }
}

$options = Get-Content -LiteralPath (Join-Path $preset 'launch.json') -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($option in $options.PSObject.Properties) {
    $config.launch | Add-Member -MemberType NoteProperty -Name $option.Name -Value $option.Value -Force
}
$json = $config | ConvertTo-Json -Depth 100
$files = [ordered]@{ 'data\7952987A\settings.ini' = 'settings.ini' }
if ($IncludeBindings) { $files['data\bindings.ini'] = 'bindings.ini' }
foreach ($file in $files.Values) {
    if (!(Test-Path -LiteralPath (Join-Path $preset $file) -PathType Leaf)) {
        throw "Missing preset file $file."
    }
}

$targets = @('launcher-config.json') + @($files.Keys)
if (!$PSCmdlet.ShouldProcess($root, "Back up and apply $name preset to $($targets -join ', ')")) {
    return
}
$backup = Join-Path $root ('backups\preset-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
[void][IO.Directory]::CreateDirectory($backup)
foreach ($relative in $targets) {
    $current = Join-Path $root $relative
    if (Test-Path -LiteralPath $current -PathType Leaf) {
        $copy = Join-Path $backup $relative
        [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($copy))
        [IO.File]::Copy($current, $copy)
    }
}
Write-Output "Backup: $backup"
foreach ($relative in $files.Keys) {
    $target = Join-Path $root $relative
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target))
    [IO.File]::Copy((Join-Path $preset $files[$relative]), $target, $true)
}
[IO.File]::WriteAllText($configPath, $json + [Environment]::NewLine, [Text.UTF8Encoding]::new($false))
Write-Output "Applied $name preset. Review graphics settings before playing."
