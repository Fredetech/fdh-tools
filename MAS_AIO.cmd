@echo off
setlocal EnableExtensions
title FDH GROUP - TECNOLOGIA
color 0A

:: Reabre como administrador quando necessário
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Solicitando permissao de administrador...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:MENU
cls
echo.
echo  ============================================================
echo                     FDH GROUP
echo                      TECNOLOGIA
echo  ============================================================
echo.
echo   1. Windows - Gerenciamento de licenca (consulta)
echo   2. Microsoft Office - Gerenciamento de licenca (consulta)
echo   3. Diagnostico do Sistema
echo   4. Ferramentas Extras
echo.
echo   0. Sair
echo.
set /p "OP=  Escolha uma opcao: "

if "%OP%"=="1" goto WINDOWS
if "%OP%"=="2" goto OFFICE
if "%OP%"=="3" goto DIAGNOSTICO
if "%OP%"=="4" goto EXTRAS
if "%OP%"=="0" exit /b
goto MENU

:WINDOWS
cls
echo ============================================================
echo              WINDOWS - STATUS DA LICENCA
echo ============================================================
echo.
cscript //nologo "%windir%\system32\slmgr.vbs" /dli
echo.
echo ------------------------------------------------------------
echo Para visualizar os detalhes completos:
echo.
cscript //nologo "%windir%\system32\slmgr.vbs" /dlv
echo.
pause
goto MENU

:OFFICE
cls
echo ============================================================
echo           MICROSOFT OFFICE - STATUS DA LICENCA
echo ============================================================
echo.
set "OSPP="
for %%P in (
 "%ProgramFiles%\Microsoft Office\Office16\OSPP.VBS"
 "%ProgramFiles(x86)%\Microsoft Office\Office16\OSPP.VBS"
 "%ProgramFiles%\Microsoft Office\root\Office16\OSPP.VBS"
 "%ProgramFiles(x86)%\Microsoft Office\root\Office16\OSPP.VBS"
 "%ProgramFiles%\Microsoft Office\Office15\OSPP.VBS"
 "%ProgramFiles(x86)%\Microsoft Office\Office15\OSPP.VBS"
) do (
  if exist "%%~P" set "OSPP=%%~P"
)
if not defined OSPP (
  echo O script OSPP.VBS nao foi encontrado nos caminhos comuns.
  echo Verifique se o Office esta instalado e informe a versao.
) else (
  echo Arquivo encontrado: %OSPP%
  echo.
  cscript //nologo "%OSPP%" /dstatusall
)
echo.
pause
goto MENU

:DIAGNOSTICO
cls
echo ============================================================
echo                  DIAGNOSTICO DO SISTEMA
echo ============================================================
echo.
echo --- Computador e Windows ---
hostname
ver
echo.
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type" /C:"System Boot Time"
echo.
echo --- Disco do sistema ---
wmic logicaldisk where "DeviceID='C:'" get DeviceID,FreeSpace,Size 2>nul
echo.
echo --- Status resumido da licenca Windows ---
cscript //nologo "%windir%\system32\slmgr.vbs" /xpr
echo.
echo --- Integridade: verificacao SFC ---
echo A verificacao pode levar alguns minutos.
sfc /verifyonly
echo.
pause
goto MENU

:EXTRAS
cls
echo ============================================================
echo                    FERRAMENTAS EXTRAS
echo ============================================================
echo.
echo   1. Verificar arquivos do Windows (SFC /scannow)
echo   2. Verificar imagem do Windows (DISM /CheckHealth)
echo   3. Reparar imagem do Windows (DISM /RestoreHealth)
echo   4. Abrir Windows Update
echo   5. Abrir Gerenciador de Tarefas
echo   6. Abrir Gerenciamento de Disco
echo   7. Abrir Prompt de Comando
echo   0. Voltar
echo.
set /p "EX=  Escolha uma ferramenta: "
if "%EX%"=="1" sfc /scannow & pause & goto EXTRAS
if "%EX%"=="2" DISM /Online /Cleanup-Image /CheckHealth & pause & goto EXTRAS
if "%EX%"=="3" DISM /Online /Cleanup-Image /RestoreHealth & pause & goto EXTRAS
if "%EX%"=="4" start ms-settings:windowsupdate & goto EXTRAS
if "%EX%"=="5" start taskmgr & goto EXTRAS
if "%EX%"=="6" start diskmgmt.msc & goto EXTRAS
if "%EX%"=="7" start cmd.exe & goto EXTRAS
if "%EX%"=="0" goto MENU
goto EXTRAS
