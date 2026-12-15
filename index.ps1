# FDH GROUP - Inicializador local
# Hospede este arquivo como: https://get.fredetech.com/index.ps1
# Hospede MAS_AIO.cmd na mesma pasta/raiz do site.

$ErrorActionPreference = "Stop"
$BaseUrl = "https://get.fredetech.com"
$CmdUrl  = "$BaseUrl/MAS_AIO.cmd"
$TempCmd = Join-Path $env:TEMP "FDH_GROUP_MAS_AIO.cmd"

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    Write-Host ""
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "             FDH GROUP" -ForegroundColor Green
    Write-Host "              TECNOLOGIA" -ForegroundColor Green
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "Obtendo ferramenta do servidor FDH..." -ForegroundColor Gray

    Invoke-WebRequest -Uri $CmdUrl -OutFile $TempCmd -UseBasicParsing

    if (!(Test-Path -LiteralPath $TempCmd) -or (Get-Item -LiteralPath $TempCmd).Length -lt 100) {
        throw "O arquivo CMD nao foi baixado corretamente."
    }

    Write-Host "Arquivo recebido. Iniciando..." -ForegroundColor Green
    Start-Process -FilePath $env:ComSpec -ArgumentList @("/c", "`"$TempCmd`"") -Wait
}
catch {
    Write-Host ""
    Write-Host "Falha ao iniciar a ferramenta FDH." -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Yellow
    Read-Host "Pressione ENTER para fechar"
    exit 1
}
finally {
    if (Test-Path -LiteralPath $TempCmd) {
        Remove-Item -LiteralPath $TempCmd -Force -ErrorAction SilentlyContinue
    }
}
