Set-Location $PSScriptRoot

Import-Module NovaModuleTools -ErrorAction Stop

$projectName = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'project.json') -Raw | ConvertFrom-Json).ProjectName
$distModuleDir = Join-Path $PSScriptRoot "dist/$projectName"
$distManifestPath = Join-Path $distModuleDir "$projectName.psd1"

Invoke-NovaBuild
& (Join-Path $PSScriptRoot 'scripts/build/Invoke-ScriptAnalyzerCI.ps1')
Get-Module $projectName -All | Remove-Module -Force -ErrorAction SilentlyContinue
Import-Module $distManifestPath -Force

Invoke-NovaTest
Test-NovaBuild
