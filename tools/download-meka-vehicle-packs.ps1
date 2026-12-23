param(
    [string]$Destination = (Join-Path $PSScriptRoot "..\incoming\vehicle-packs")
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$items = @(
    @{
        Name = "pack_viaturas_leves"
        Url  = "https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mtasa_pack_de_viaturas_leves.zip"
        File = "mtasa_pack_de_viaturas_leves.zip"
    }
)

New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$report = Join-Path $Destination "DOWNLOAD-REPORT.txt"

foreach ($item in $items) {
    $archive = Join-Path $Destination $item.File
    $stage = Join-Path $Destination ($item.Name + "_STAGING")

    Write-Host "Baixando $($item.Name)..."
    try {
        Invoke-WebRequest -Uri $item.Url -OutFile $archive -UseBasicParsing
        if (!(Test-Path $archive) -or (Get-Item $archive).Length -lt 1024) {
            throw "Download vazio ou pequeno demais."
        }

        $zip = [System.IO.Compression.ZipFile]::OpenRead($archive)
        try {
            $entries = @($zip.Entries)
            $blocked = @($entries | Where-Object {
                $_.FullName -match '\.(exe|dll|bat|cmd|ps1|vbs|js|scr|msi)$'
            })
            $lines = @(
                "Pacote: $($item.Name)"
                "Arquivo: $archive"
                "Tamanho: $((Get-Item $archive).Length) bytes"
                "SHA256: $((Get-FileHash $archive -Algorithm SHA256).Hash)"
                "Entradas: $($entries.Count)"
                ""
                "Arquivos:"
                ($entries | ForEach-Object { "$($_.FullName) [$($_.Length) bytes]" })
                ""
                "Executaveis/scripts suspeitos encontrados: $($blocked.Count)"
                ($blocked | ForEach-Object { $_.FullName })
            )
            $lines | Out-File -FilePath $report -Append -Encoding utf8

            if ($blocked.Count -gt 0) {
                Write-Warning "O ZIP contém arquivos executáveis/scripts. Não será extraído."
                continue
            }
        }
        finally {
            $zip.Dispose()
        }

        if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
        Expand-Archive -LiteralPath $archive -DestinationPath $stage -Force
        Write-Host "Extraído em staging: $stage"
    }
    catch {
        "FALHA $($item.Name): $($_.Exception.Message)" | Out-File -FilePath $report -Append -Encoding utf8
        Write-Warning $_.Exception.Message
    }
}

Write-Host "Relatório: $report"
Write-Host "IMPORTANTE: os arquivos ficam em staging; nada foi instalado nos resources automaticamente."
