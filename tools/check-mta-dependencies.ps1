param(
    [Parameter(Mandatory = $false)]
    [string]$ResourcesPath = (Join-Path $PSScriptRoot "..\distribution\windows\MEKA_CITY_SERVER\mods\deathmatch\resources")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ResourcesPath -PathType Container)) {
    Write-Host "Pasta de resources nao encontrada: $ResourcesPath" -ForegroundColor Red
    Write-Host "Passe o caminho da pasta resources do seu servidor como argumento." -ForegroundColor Yellow
    exit 2
}

$resourceMap = @{}
Get-ChildItem -LiteralPath $ResourcesPath -Directory -Recurse | ForEach-Object {
    $meta = Join-Path $_.FullName "meta.xml"
    if (Test-Path -LiteralPath $meta -PathType Leaf) {
        $resourceMap[$_.Name] = $meta
    }
}

if ($resourceMap.Count -eq 0) {\n    Write-Host "Nenhum resource com meta.xml foi encontrado. Verificacao cancelada para evitar falso OK." -ForegroundColor Red\n    exit 3\n}\n\n$missing = New-Object System.Collections.Generic.List[string]
$checked = 0

foreach ($entry in $resourceMap.GetEnumerator()) {
    try {
        [xml]$xml = Get-Content -LiteralPath $entry.Value -Raw
    } catch {
        Write-Host "META XML INVALIDO: $($entry.Value)" -ForegroundColor Red
        continue
    }

    foreach ($include in @($xml.meta.include)) {
        if ($null -eq $include) { continue }
        $dependency = [string]$include.resource
        if ([string]::IsNullOrWhiteSpace($dependency)) { continue }
        $checked++
        if (-not $resourceMap.ContainsKey($dependency)) {
            $missing.Add("$($entry.Key) -> $dependency")
        }
    }
}

Write-Host ""
Write-Host "MEKA CITY - VERIFICADOR DE DEPENDENCIAS MTA" -ForegroundColor Cyan
Write-Host "Resources encontrados: $($resourceMap.Count)"
Write-Host "Dependencias verificadas: $checked"

if ($missing.Count -gt 0) {
    Write-Host ""
    Write-Host "DEPENDENCIAS AUSENTES ($($missing.Count)):" -ForegroundColor Red
    $missing | Sort-Object -Unique | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    Write-Host ""
    Write-Host "Nao inicie o gamemode principal ate revisar os itens acima." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Nenhuma dependencia declarada por <include> esta ausente." -ForegroundColor Green
Write-Host "Isso nao substitui o teste real de inicializacao no MTA." -ForegroundColor Yellow
exit 0
