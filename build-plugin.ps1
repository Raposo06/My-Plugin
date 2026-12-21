<#
.SYNOPSIS
  Builds foxcore.plugin from foxcore-plugin/.

.DESCRIPTION
  Zips foxcore-plugin/ into foxcore.plugin at the repo root, and verifies the
  result has no node_modules/ entries and no "@"-scoped package paths (Claude's
  plugin loader rejects zips containing either).

  Remember: the plugin runs from Claude's REMOTE upload, not this local
  folder. Rebuilding does nothing until you re-upload foxcore.plugin.

.EXAMPLE
  .\build-plugin.ps1
#>

$ErrorActionPreference = 'Stop'

$root          = $PSScriptRoot
$pluginDir     = Join-Path $root 'foxcore-plugin'
$outputZip     = Join-Path $root 'foxcore.plugin'

if (-not (Test-Path $pluginDir)) {
    throw "foxcore-plugin/ not found next to this script at $root"
}

Write-Output "=== Zipping plugin ==="
$tempZip = Join-Path $root 'foxcore.zip'
if (Test-Path $tempZip) { Remove-Item $tempZip -Force }
Compress-Archive -Path "$pluginDir\*" -DestinationPath $tempZip -Force
if (Test-Path $outputZip) { Remove-Item $outputZip -Force }
Move-Item $tempZip $outputZip

# --- Verify ---
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead($outputZip)
try {
    $entries = $zip.Entries | ForEach-Object { $_.FullName }
    $atPaths = $entries | Where-Object { $_ -like '*@*' }
    $nodeModules = $entries | Where-Object { $_ -like '*node_modules*' }

    Write-Output ""
    Write-Output "Built: $outputZip ($((Get-Item $outputZip).Length) bytes, $($entries.Count) entries)"

    if ($atPaths) {
        Write-Warning "Zip contains @-scoped paths - will likely fail 'invalid characters' check on upload:"
        $atPaths | ForEach-Object { Write-Warning "  $_" }
    }
    if ($nodeModules) {
        Write-Warning "Zip still contains node_modules entries:"
        $nodeModules | Select-Object -First 5 | ForEach-Object { Write-Warning "  $_" }
    }
    if (-not $atPaths -and -not $nodeModules) {
        Write-Output "Clean: no @-scoped paths, no node_modules."
    }
}
finally {
    $zip.Dispose()
}

Write-Output ""
Write-Output "Next step: re-upload foxcore.plugin in Claude (it runs from the remote copy, not this folder)."
