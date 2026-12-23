param(
    [string]$Destination = (Join-Path $PSScriptRoot "..\distribution\windows\MEKA_CITY_LAB\mods\deathmatch\resources\[meka-models]")
)

$ErrorActionPreference = "Stop"
$version = "v6.0.1"
$repo = "https://github.com/Fernando-A-Rocha/mta-add-models"
$zipUrl = "https://api.github.com/repos/Fernando-A-Rocha/mta-add-models/zipball/$version"
$temp = Join-Path $env:TEMP ("meka-newmodels-" + [guid]::NewGuid().ToString("N"))
$zip = Join-Path $temp "newmodels.zip"
$extract = Join-Path $temp "extract"
$target = Join-Path $Destination "newmodels_red"

try {
    New-Item -ItemType Directory -Force -Path $temp, $extract | Out-Null

    if (Test-Path $target) {
        throw "O destino já existe: $target. Faça backup ou remova manualmente a cópia de laboratório antes de repetir. Nada foi sobrescrito."
    }

    Write-Host "Baixando Newmodels $version do repositório oficial..."
    Invoke-WebRequest -Uri $zipUrl -OutFile $zip -Headers @{ "User-Agent" = "MEKA-CITY-Lab-Setup" }

    $hash = (Get-FileHash -Path $zip -Algorithm SHA256).Hash
    Expand-Archive -Path $zip -DestinationPath $extract -Force

    $resourceMeta = Get-ChildItem -Path $extract -Filter "meta.xml" -Recurse |
        Where-Object { $_.Directory.Name -eq "newmodels_red" } |
        Select-Object -First 1

    if (-not $resourceMeta) {
        throw "Não encontrei newmodels_red/meta.xml no ZIP. O pacote baixado não tem a estrutura esperada."
    }

    $source = $resourceMeta.Directory.FullName
    [xml]$meta = Get-Content -LiteralPath $resourceMeta.FullName -Raw
    $min = $meta.meta.min_mta_version
    if (-not $min) { throw "O meta.xml não declara min_mta_version; interrompendo a preparação." }

    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    Copy-Item -LiteralPath $source -Destination $target -Recurse

    $manifest = @"
MEKA CITY — laboratório de modelos
Recurso: Newmodels v6 Red
Versão fixada: $version
Origem oficial: $repo
Licença: GPL-3.0 (preservar LICENSE/avisos e cumprir a GPL ao redistribuir)
SHA-256 do ZIP baixado: $hash
Mínimo declarado no meta.xml — cliente: $($min.client); servidor: $($min.server)

Este recurso foi apenas preparado em laboratório. NÃO foi instalado no servidor principal.
Consulte docs/TESTE_LAB_MODELOS_HUD.md antes de iniciar.
"@
    Set-Content -LiteralPath (Join-Path $Destination "ORIGEM-NEW-MODELS.txt") -Value $manifest -Encoding UTF8

    Write-Host ""
    Write-Host "Preparação concluída:"
    Write-Host $target
    Write-Host "SHA-256: $hash"
    Write-Host "Mínimo MTA client: $($min.client)"
    Write-Host "Mínimo MTA server: $($min.server)"
    Write-Host "Nenhum arquivo do servidor principal foi alterado."
}
finally {
    if (Test-Path $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
}
