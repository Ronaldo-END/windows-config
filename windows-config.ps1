# Configura a política de execução para permitir a execução do script
Set-ExecutionPolicy RemoteSigned -Scope Process -Force

# Instala automaticamente o NuGet, caso necessário
if (!(Get-PackageProvider -Name NuGet -ErrorAction SilentlyContinue)) {
    Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force
    Import-PackageProvider -Name NuGet -Force
}   

# Verifica se o script está sendo executado como administrador
If (-Not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Execute este script como Administrador!" -ForegroundColor Red
    Exit
}

# Instala o módulo DisplaySettings, caso necessário
if (-not (Get-Module -ListAvailable -Name DisplaySettings)) {
    Install-Module -Name DisplaySettings -Force
}
Set-ExecutionPolicy RemoteSigned

# Define configurações do sistema
Write-Host "Definindo configurações do sistema..."

# Define a posição da barra de tarefas para a esquerda
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarAl" -Value 0

# Desativa a suspensão e outras opções de economia de energia
powercfg -change -standby-timeout-ac 0
powercfg -change -standby-timeout-dc 0
powercfg -change -monitor-timeout-ac 0
powercfg -change -monitor-timeout-dc 0
powercfg -change -disk-timeout-ac 0
powercfg -change -disk-timeout-dc 0
powercfg -change -hibernate-timeout-ac 0
powercfg -change -hibernate-timeout-dc 0

# Ativa o Sensor de Armazenamento
New-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" -Name "01" -Value 1 -PropertyType DWORD -Force

# Ativa a opção "Finalizar tarefa" na barra de tarefas
New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" -Force | Out-Null
New-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" -Name "TaskbarEndTask" -Value 1 -PropertyType DWORD -Force

# Ajusta o layout do Menu Iniciar para priorizar aplicativos fixados
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name Start_Layout -Value 1

# Ativa LongPath para permitir caminhos longos
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" -Name "LongPathsEnabled" -Value 1 -Type DWORD

# Desativa o Windows Hello como obrigatório para contas Microsoft
reg ADD "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device" /v DevicePasswordLessBuildVersion /t REG_DWORD /d 0 /f

# Desativa os efeitos de transparência
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "EnableTransparency" -Value 0

# Define o caminho para as configurações de desempenho no registro
$performancePath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects"

# Reinicia o Explorador do Windows para aplicar as alterações
Stop-Process -Name explorer -Force
Start-Process explorer
