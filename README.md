# Windows Config

Script de configuracao pos-instalacao para Windows 10 e Windows 11. O script principal esta em [windows-config.bat](windows-config.bat), sem dependencia de modulos PowerShell.

## Como executar

1. Baixe ou clone este repositorio.
2. Clique com o botao direito em `windows-config.bat` e escolha **Executar como administrador**.
3. Confirme a solicitacao do Controle de Conta de Usuario.
4. Aguarde o reinicio do Explorador do Windows. Reinicie o computador se alguma alteracao nao aparecer.

O script modifica configuracoes do perfil atual em `HKCU` e configuracoes do sistema em `HKLM`. Se voce usar credenciais de outra conta de administrador na solicitacao do Windows, os ajustes de perfil serao aplicados a essa outra conta. Para ajustar seu proprio perfil, execute com uma conta que tenha permissao de administrador.

## Configuracoes aplicadas

- Alinha os botoes da barra de tarefas a esquerda, quando suportado pelo Windows.
- Desativa suspensao, desligamento do monitor, desligamento do disco e hibernacao por tempo, tanto na tomada quanto na bateria.
- Ativa o Sensor de Armazenamento para o perfil atual.
- Habilita a opcao **Finalizar tarefa** nas configuracoes da barra de tarefas.
- Define o layout do menu Iniciar para priorizar aplicativos fixados.
- Ativa o suporte do sistema a caminhos longos.
- Permite o uso de senha em contas Microsoft com Windows Hello.
- Desativa os efeitos de transparencia para o perfil atual.
- Reinicia o Explorador do Windows para aplicar as alteracoes visuais.

## Observacoes

- O script exige permissao de administrador para alterar configuracoes do sistema.
- Configuracoes em `HKCU` afetam somente o perfil que executa o arquivo. A barra de tarefas e algumas opcoes podem variar conforme a versao do Windows.
- Desativar suspensao, desligamento da tela e hibernacao pode aumentar o consumo de energia, especialmente em notebooks.
- O Windows pode exigir reinicializacao ou novo inicio de sessao para aplicar algumas alteracoes.
- Revise as configuracoes antes de executar em um computador de trabalho ou compartilhado.
