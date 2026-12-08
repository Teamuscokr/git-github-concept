$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repoRoot "src\presentation.html"
$releaseDirectory = Join-Path $repoRoot "release"
$releaseFile = Get-ChildItem -LiteralPath $releaseDirectory -Filter "*.html" | Select-Object -First 1

if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Source presentation not found: $source"
}
if (-not $releaseFile) {
    throw "Release HTML target not found in $releaseDirectory"
}

Copy-Item -LiteralPath $source -Destination $releaseFile.FullName -Force
Write-Output "Release presentation written to $($releaseFile.FullName)"
