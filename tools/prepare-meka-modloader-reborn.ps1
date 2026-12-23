param(
    [string]$Destination = (Join-Path $PSScriptRoot "..\distribution\windows\MEKA_CITY_LAB\mods\deathmatch\resources\[meka-models]")
)

$ErrorActionPreference = "Stop"
$version = "v1.2.2"
$sourceRepo = "https://github.com/Fernando-A-Rocha/mta-modloader-reborn"
$zipUrl = "https://api.github.com/repos/Fernando-A-Rocha/mta-modloader-reborn/zipball/$version"
$temp = Join-Path $env:TEMP ("meka-modloader-reborn-" + [guid]::NewGuid().ToString("N"))
$zip = Join-Path $temp "modloader-reborn.zip"
$extract = Join-Path $temp "extract"
$target = Join-Path $Destination "modloader_reborn"

try {
    New-Item -ItemType Directory -Force -Path $temp, $extract | Out-Null

    if (Test-Path $target) {
        throw "O destino já existe: $target. Nada foi sobrescrito."
    }

    Write-Host "Baixando Modloader Reborn $version do repositório oficial..."
    Invoke-WebRequest -Uri $zipUrl -OutFile $zip -Headers @{ "User-Agent" = "MEKA-CITY-Lab-Setup" }
    $hash = (Get-FileHash -Path $zip -Algorithm SHA256).Hash
    Expand-Archive -Path $zip -DestinationPath $extract -Force

    $resourceMeta = Get-ChildItem -Path $extract -Filter "meta.xml" -Recurse |
        Where-Object { $_.Directory.Name -eq "modloader_reborn" } |
        Select-Object -First 1
    if (-not $resourceMeta) {
        throw "Não encontrei modloader_reborn/meta.xml no ZIP. Estrutura inesperada."
    }

    $source = $resourceMeta.Directory.FullName
    [xml]$meta = Get-Content -LiteralPath $resourceMeta.FullName -Raw
    $info = $meta.meta.info
    $min = $meta.meta.min_mta_version
    $acl = $meta.meta.aclrequest.right | Where-Object { $_.name -eq "general.ModifyOtherObjects" }

    if (-not $min) { throw "O meta.xml não declara min_mta_version; interrompendo." }
    if ($info.version -ne "1.2.2") { throw "Versão interna inesperada: $($info.version)." }

    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    Copy-Item -LiteralPath $source -Destination $target -Recurse

    $license = Get-ChildItem -Path $extract -Filter "LICENSE" -Recurse | Select-Object -First 1
    if ($license) {
        Copy-Item -LiteralPath $license.FullName -Destination (Join-Path $Destination "LICENSE-MODLOADER-REBORN.txt")
    }

    $manifest = @"
MEKA CITY — laboratório de recursos
Recurso: Modloader Reborn
Versão fixada: $version
Origem oficial: $sourceRepo
Licença declarada no repositório: GPL-3.0
SHA-256 do ZIP: $hash
Mínimo no meta.xml — cliente: $($min.client); servidor: $($min.server)
ACL solicitada no meta.xml: $(if ($acl) { $acl.name } else { "nenhuma" })

O recurso está apenas preparado no laboratório. NÃO foi instalado no servidor principal.
A permissão ACL solicitada não deve ser aprovada automaticamente. O teste básico de arquivos
dentro da própria pasta do resource deve ser feito sem conceder Admin nem direitos amplos.
Consulte docs/TESTE_LAB_MODELOS_HUD.md antes de iniciar.
"@
    Set-Content -LiteralPath (Join-Path $Destination "ORIGEM-MODLOADER-REBORN.txt") -Value $manifest -Encoding UTF8

    Write-Host ""
    Write-Host "Preparação concluída: $target"
    Write-Host "Versão: $($info.version)"
    Write-Host "Mínimo cliente: $($min.client)"
    Write-Host "Mínimo servidor: $($min.server)"
    Write-Host "ACL declarada: $(if ($acl) { $acl.name } else { 'nenhuma' })"
    Write-Host "SHA-256: $hash"
    Write-Host "Nenhum arquivo do servidor principal foi alterado."
}
finally {
    if (Test-Path $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
}
