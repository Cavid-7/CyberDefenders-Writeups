param([Parameter(Mandatory=$true)][string]$LabName)

$base = Join-Path (Get-Location) $LabName
if (Test-Path $base) { Write-Error "$LabName already exists."; exit 1 }

New-Item -ItemType Directory -Path $base | Out-Null
"IOCs","detection","filters","images" | ForEach-Object {
    New-Item -ItemType Directory -Path (Join-Path $base $_) | Out-Null
}
"README.md","writeup.md","attack-timeline.md","mitre-attack-mapping.md","recommendations.md",
"IOCs/iocs.md","detection/rules.md","filters/filters.md","images/.gitkeep" | ForEach-Object {
    New-Item -ItemType File -Path (Join-Path $base $_) | Out-Null
}
Write-Host "Created lab structure: $base"
