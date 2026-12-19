# Configuração do Windows

Arquivo em lote para aplicar ajustes pós-instalação no Windows 10 e no Windows 11.

## Como usar

1. Baixe ou clone este repositório.
2. Clique com o botão direito em `windows-config.bat` e escolha **Executar como administrador**.
3. Confirme a solicitação do Controle de Conta de Usuário.
4. Aguarde o reinício do Explorador de Arquivos. Reinicie o computador se alguma alteração não for aplicada imediatamente.

As configurações em `HKCU` são aplicadas ao perfil da conta que executa o arquivo. As configurações em `HKLM` e as opções de energia exigem privilégios de administrador. Se a solicitação do Windows pedir as credenciais de outra conta, os ajustes de perfil serão aplicados a essa conta.

## Ajustes realizados

- Alinha os botões da barra de tarefas à esquerda, quando essa opção é compatível com a versão do Windows.
- Desativa a suspensão, a hibernação e o desligamento automático da tela e do disco, tanto na tomada quanto na bateria.
- Ativa o Sensor de Armazenamento para o perfil atual.
- Habilita a opção **Finalizar tarefa** nas configurações da barra de tarefas.
- Define o layout do menu Iniciar para priorizar os aplicativos fixados.
- Ativa o suporte do sistema a caminhos longos.
- Permite o uso de senha em contas Microsoft com o Windows Hello.
- Desativa os efeitos de transparência para o perfil atual.
- Reinicia o Explorador de Arquivos para aplicar as alterações visuais.

## Observações

- As opções disponíveis podem variar conforme a edição e a versão do Windows.
- Desativar a suspensão, a hibernação e o desligamento automático da tela pode aumentar o consumo de energia, especialmente em notebooks.
- Algumas alterações podem exigir que você encerre a sessão ou reinicie o computador.
- Revise os ajustes antes de executar o arquivo em um computador de trabalho ou compartilhado.
