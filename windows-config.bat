@echo off
setlocal
chcp 65001 >nul
title Configuração do Windows

echo ========================================
echo   Configuração pós-instalação do Windows
echo ========================================
echo.

REM Verifica se o arquivo está sendo executado com privilégios de administrador.
fltmc >nul 2>&1
if errorlevel 1 (
    echo ERRO: execute este arquivo como Administrador.
    echo Clique com o botão direito em windows-config.bat e selecione
    echo "Executar como administrador".
    pause
    exit /b 1
)

echo Aplicando configurações ao perfil atual...

REM Alinha os botões da barra de tarefas à esquerda no Windows 11.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

REM Desativa suspensão, desligamento da tela, desligamento do disco e hibernação por tempo.
REM As opções são aplicadas tanto para o uso na tomada quanto para o uso da bateria.
powercfg -change -standby-timeout-ac 0
if errorlevel 1 set "FAILED=1"
powercfg -change -standby-timeout-dc 0
if errorlevel 1 set "FAILED=1"
powercfg -change -monitor-timeout-ac 0
if errorlevel 1 set "FAILED=1"
powercfg -change -monitor-timeout-dc 0
if errorlevel 1 set "FAILED=1"
powercfg -change -disk-timeout-ac 0
if errorlevel 1 set "FAILED=1"
powercfg -change -disk-timeout-dc 0
if errorlevel 1 set "FAILED=1"
powercfg -change -hibernate-timeout-ac 0
if errorlevel 1 set "FAILED=1"
powercfg -change -hibernate-timeout-dc 0
if errorlevel 1 set "FAILED=1"

REM Ativa o Sensor de Armazenamento para o perfil atual.
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /v 01 /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Habilita a opção Finalizar tarefa nas configurações da barra de tarefas.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v TaskbarEndTask /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Prioriza os aplicativos fixados no layout do menu Iniciar.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_Layout /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Ativa o suporte do sistema a caminhos longos.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Permite o uso de senha em contas Microsoft com o Windows Hello.
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device" /v DevicePasswordLessBuildVersion /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

REM Desativa os efeitos de transparência para o perfil atual.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

echo.
echo Reiniciando o Explorador de Arquivos para aplicar as alterações...
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe

if defined FAILED (
    echo.
    echo A operação terminou com avisos. Uma ou mais configurações podem não ter sido aplicadas.
    echo Verifique as permissões e execute novamente como Administrador.
    pause
    exit /b 1
)

echo.
echo Configurações aplicadas.
echo Algumas alterações podem exigir que você encerre a sessão ou reinicie o Windows.
pause
exit /b 0
