@echo off
setlocal
chcp 65001 >nul
title Windows Config

echo ========================================
echo   Configuracao pos-instalacao do Windows
echo ========================================
echo.

REM Verifica se o arquivo esta sendo executado com privilegios de administrador.
fltmc >nul 2>&1
if errorlevel 1 (
    echo ERRO: execute este arquivo como Administrador.
    echo Clique com o botao direito em windows-config.bat e selecione
    echo "Executar como administrador".
    pause
    exit /b 1
)

echo Aplicando configuracoes do perfil atual...

REM Alinha os botoes da barra de tarefas a esquerda no Windows 11.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

REM Desativa suspensao, desligamento de tela e desligamento de disco na tomada e na bateria.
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

REM Ativa Finalizar tarefa nas configuracoes da barra de tarefas.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v TaskbarEndTask /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Prioriza aplicativos fixados no layout do menu Iniciar.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_Layout /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Ativa suporte a caminhos longos para o sistema.
reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled /t REG_DWORD /d 1 /f >nul
if errorlevel 1 set "FAILED=1"

REM Permite o uso de senha em contas Microsoft com Windows Hello.
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device" /v DevicePasswordLessBuildVersion /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

REM Desativa os efeitos de transparencia para o perfil atual.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "FAILED=1"

echo.
echo Reiniciando o Explorador do Windows para aplicar as alteracoes...
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe

if defined FAILED (
    echo.
    echo Concluido com avisos. Uma ou mais configuracoes podem nao ter sido aplicadas.
    echo Verifique as permissoes e tente novamente como Administrador.
    pause
    exit /b 1
)

echo.
echo Configuracoes aplicadas.
echo Algumas alteracoes podem exigir que voce saia da conta ou reinicie o Windows.
pause
exit /b 0
