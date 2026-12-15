# FDH GROUP - Inicializador
# Repositorio oficial: https://github.com/Fredetech/fdh-tools
# Baixa o menu CMD diretamente do GitHub (branch main).

$ErrorActionPreference = "Stop"

$CmdUrl  = "https://raw.githubusercontent.com/Fredetech/fdh-tools/main/MAS_AIO.cmd"
$TempCmd = Join-Path $env:TEMP "FDH_GROUP_MAS_AIO.cmd"

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    Write-Host ""
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "                 FDH GROUP" -ForegroundColor Green
    Write-Host "                  TECNOLOGIA" -ForegroundColor Green
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "Baixando ferramenta do repositorio FDH..." -ForegroundColor Gray

    Invoke-WebRequest -Uri $CmdUrl -OutFile $TempCmd -UseBasicParsing

    if (!(Test-Path -LiteralPath $TempCmd) -or (Get-Item -LiteralPath $TempCmd).Length -lt 100) {
        throw "O arquivo CMD nao foi baixado corretamente."
    }

    Write-Host "Download concluido. Iniciando..." -ForegroundColor Green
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
