# MEKA CITY — diagnóstico do cadastro e personagens

## O que já existe na base herdada

A base vRoleplay já possui uma tela de entrada com duas vistas:
- Login de conta.
- Registro de conta com usuário, senha, confirmação de senha, e-mail e aceite das regras.

O fluxo de registro usa os eventos `checkRegisterAllowed` e `accountregister`. O login usa `accountlogin`.

No servidor, `vrp/server/classes/Player/Account.lua` administra contas. Após login bem-sucedido, a rotina consulta a tabela `??_character`. Se não houver personagem para a conta, chama `player:createCharacter()`.

O método atual `Player:createCharacter()`, em `vrp/server/classes/Player/Player.lua`, cria automaticamente um único registro de personagem com:
- Skin inicial padrão (`NOOB_SKIN`);
- posição inicial (`NOOB_SPAWN`);
- dinheiro inicial (`START_MONEY_BAR`);
- vida inicial 100.

Portanto, a base tem **conta + um personagem inicial automático**, mas a inspeção não encontrou uma tela de criação/seleção com nome, aparência e múltiplos personagens. Não devemos confundir o registro da conta com criação de personagem.

## Decisão para MEKA CITY

Preservar o login e o registro de conta já existentes. Não criar um segundo sistema de autenticação paralelo e não substituir a rotina de conta antes de testar a base completa com banco de dados.

A evolução recomendada é transformar o personagem automático em um fluxo de primeiro acesso, mantendo compatibilidade com a estrutura atual da tabela `character`.

## Fluxo proposto

1. **Conta:** jogador cria ou acessa sua conta.
2. **Verificação:** servidor verifica se existe personagem vinculado ao ID da conta.
3. **Primeiro acesso:** se não existir, abrir uma tela de criação.
4. **Dados iniciais:** solicitar nome e sobrenome do personagem e selecionar aparência/skin entre opções permitidas.
5. **Validação no servidor:** validar comprimento, caracteres, nomes proibidos e skin permitida; nunca confiar somente no cliente.
6. **Persistência:** gravar o personagem usando o ID da conta e os campos existentes na tabela. Não aceitar dinheiro, posição ou permissões enviados pelo cliente.
7. **Entrada na cidade:** carregar o personagem e enviá-lo ao ponto de spawn oficial da MEKA CITY.
8. **Próximos passos:** seleção de personagem só deve ser adicionada se a estrutura de banco e os métodos de carregamento forem ampliados de forma consistente para suportar mais de um personagem por conta.

## Regras de segurança e compatibilidade

- Senhas continuam sob responsabilidade do sistema de contas existente; nunca armazenar senha em texto puro.
- O servidor é a autoridade para validar e salvar dados.
- Não alterar IDs, chaves primárias ou nomes de tabelas herdados sem migração SQL testada.
- Não ativar esse fluxo na instalação MTA vanilla: ele depende da base vRoleplay, dos recursos associados e do MariaDB configurado.
- Não copiar apenas `vrp` para o servidor vanilla e esperar que o cadastro funcione.

## Situação

Este documento é um diagnóstico técnico baseado na inspeção do código atual. Nenhum código de autenticação, tabela SQL ou fluxo de personagem foi alterado nesta etapa.

## Próxima implementação

Implementar a tela de primeiro personagem e o evento servidor correspondente em uma branch de desenvolvimento, depois validar:
- conta nova;
- conta já existente com personagem;
- nome inválido ou repetido;
- skin não permitida;
- desconexão durante a criação;
- persistência após reiniciar o servidor.

Só depois integrar à inicialização padrão da base.
