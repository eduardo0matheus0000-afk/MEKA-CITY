[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ZipPath,
    [string]$OutputDirectory = ".\meka-asset-audit",
    [int]$MaxTextFileBytes = 2097152,
    [long]$MaxEntryBytes = 536870912
)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$resolvedZip = (Resolve-Path -LiteralPath $ZipPath).Path
if ([IO.Path]::GetExtension($resolvedZip).ToLowerInvariant() -ne ".zip") { throw "Informe um arquivo .zip." }
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$zip = [IO.Compression.ZipFile]::OpenRead($resolvedZip)
$blockedExtensions = @(".exe", ".dll", ".bat", ".cmd", ".ps1", ".vbs", ".scr", ".msi", ".com", ".jar", ".js")
$textExtensions = @(".lua", ".xml", ".ini", ".txt", ".md", ".cfg", ".json", ".readme")
$rows = [System.Collections.Generic.List[object]]::new()
$findings = [System.Collections.Generic.List[string]]::new()
$sha = [Security.Cryptography.SHA256]::Create()
try {
    foreach ($entry in $zip.Entries) {
        if ([string]::IsNullOrWhiteSpace($entry.Name)) { continue }
        $ext = [IO.Path]::GetExtension($entry.Name).ToLowerInvariant()
        $status = "OK"
        if ($blockedExtensions -contains $ext) {
            $status = "BLOQUEAR-REVISAR"
            $findings.Add("Extensão executável/suspeita: $($entry.FullName)")
        } elseif ($entry.Length -eq 0) { $status = "VAZIO" }
        $entryHash = ""
        if ($entry.Length -gt $MaxEntryBytes) {
            $status = "GRANDE-REVISAR"
            $findings.Add("Arquivo excede limite de leitura/hash: $($entry.FullName) ($($entry.Length) bytes)")
        } else {
            $stream = $entry.Open()
            try { $entryHash = ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace("-", "").ToLowerInvariant() }
            finally { $stream.Dispose() }
        }
        $rows.Add([pscustomobject]@{ Caminho=$entry.FullName; Extensao=$ext; Bytes=$entry.Length; SHA256=$entryHash; Status=$status })
        if (($textExtensions -contains $ext) -and $entry.Length -le $MaxTextFileBytes) {
            $readerStream = $entry.Open()
            try {
                $reader = [IO.StreamReader]::new($readerStream, [Text.Encoding]::UTF8, $true)
                $content = $reader.ReadToEnd()
                $reader.Dispose()
            } finally { $readerStream.Dispose() }
            if ($content -match '(?i)author|credit|cr[eé]dit|by\s+') {
                $findings.Add("Possíveis créditos/autoria em $($entry.FullName):")
                ($content -split '\r?\n' | Where-Object { $_ -match '(?i)author|credit|cr[eé]dit|by\s+' } | Select-Object -First 12) | ForEach-Object { $findings.Add("  " + $_.Trim()) }
            }
            if ($content -match '(?i)\b(vehicle|car|model|replace|vehicleid|modelid)\b') {
                $findings.Add("Referências a veículo/modelo em $($entry.FullName):")
                ($content -split '\r?\n' | Where-Object { $_ -match '(?i)\b(vehicle|car|model|replace|vehicleid|modelid)\b' } | Select-Object -First 15) | ForEach-Object { $findings.Add("  " + $_.Trim()) }
            }
        }
    }
} finally { $zip.Dispose(); $sha.Dispose() }
$csvPath = Join-Path $OutputDirectory "meka-asset-files.csv"
$reportPath = Join-Path $OutputDirectory "meka-asset-report.txt"
$rows | Sort-Object Caminho | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $csvPath
$summary = @(
    "MEKA CITY - AUDITORIA ESTATICA DE PACOTE MTA",
    "Arquivo: $resolvedZip",
    "Data: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
    "Arquivos listados: $($rows.Count)",
    "DFF: $(($rows | Where-Object Extensao -eq '.dff').Count)",
    "TXD: $(($rows | Where-Object Extensao -eq '.txd').Count)",
    "COL: $(($rows | Where-Object Extensao -eq '.col').Count)",
    "Lua: $(($rows | Where-Object Extensao -eq '.lua').Count)",
    "XML: $(($rows | Where-Object Extensao -eq '.xml').Count)",
    "Arquivos que exigem bloqueio/revisao: $(($rows | Where-Object Status -eq 'BLOQUEAR-REVISAR').Count)",
    "Arquivos grandes ignorados no hash: $(($rows | Where-Object Status -eq 'GRANDE-REVISAR').Count)",
    "",
    "ATENCAO: ferramenta estatica. Nao extrai, nao executa scripts, nao valida geometria DFF/TXD e nao comprova licenca/autorizacao.",
    "",
    "ACHADOS:"
) + $findings
$summary | Set-Content -Encoding UTF8 -Path $reportPath
Write-Host "Auditoria concluida."
Write-Host "CSV: $((Resolve-Path $csvPath).Path)"
Write-Host "Relatorio: $((Resolve-Path $reportPath).Path)"
Write-Host "Nenhum arquivo foi extraido ou executado."
