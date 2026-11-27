$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$jsonPath = Join-Path $root "graph.json"
$jsPath = Join-Path $root "graph.data.js"

$raw = (Get-Content -Path $jsonPath -Raw -Encoding UTF8).Trim()
# Validate JSON before writing mirror
$null = $raw | ConvertFrom-Json

$content = "// Auto-generated from graph.json by scripts/sync-map.ps1. Do not edit manually.`nwindow.LEARN_GRAPH = $raw;`n"
[System.IO.File]::WriteAllText($jsPath, $content, [System.Text.UTF8Encoding]::new($false))
Write-Host "Synced graph.json -> graph.data.js successfully."
