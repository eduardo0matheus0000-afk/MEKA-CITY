# MEKA CITY — Criador de Personagem Premium

## Objetivo
Criar uma experiência de entrada com identidade visual própria da MEKA CITY, inspirada na apresentação cinematográfica de servidores GTA RP/FiveM, mas implementada em MTA:SA e integrada ao vRoleplay.

## Direção visual
- Interface widescreen, escura, elegante e com acentos em vermelho/dourado da identidade MEKA CITY.
- Personagem em destaque no centro, em prévia 3D com câmera giratória.
- Painel lateral organizado em etapas: identidade, aparência, roupas e revisão.
- Campos em português: nome, sobrenome e idade (a faixa permitida será definida nas regras do servidor).
- Seleção de modelo/skin com miniaturas e prévia imediata.
- Botões grandes: VOLTAR, ALEATÓRIO e FINALIZAR PERSONAGEM.
- Animações leves e leitura clara, sem cobrir o personagem.

## O que foi confirmado no código atual
- O fluxo de login está em `vrp/server/classes/Player/Account.lua`.
- Após login, quando não existe personagem, o código chama `player:createCharacter()`.
- `Player:createCharacter()` está em `vrp/server/classes/Player/Player.lua` e atualmente cria imediatamente um personagem padrão usando `NOOB_SKIN`, `NOOB_SPAWN` e `START_MONEY_BAR`.
- A tabela `vrp_character` em `vrp/tables.sql` guarda a skin e os dados do personagem, mas não possui campos próprios para nome, sobrenome, idade ou gênero.
- O cliente vRoleplay inicia em `vrp/client/Main.lua`; o recurso já possui dados de skins em `vrp/client/skindata.lua` e recursos de roupas CJ.

## Integração necessária (não pular)
1. Interromper a criação automática do personagem padrão e abrir o fluxo de criação somente para contas sem personagem.
2. Definir o modelo de dados para identidade do personagem. Antes de alterar a tabela, conferir como o prefixo SQL e as migrações do vRoleplay são gerenciados.
3. Criar eventos cliente-servidor com validação no servidor. Nunca confiar no nome, idade, skin ou preço enviados pelo cliente sem validação.
4. Salvar a identidade e a skin na base e só então chamar o carregamento/spawn do personagem.
5. Garantir que contas com personagem existente continuem entrando normalmente.
6. Criar um modo de prévia que não altere o personagem real nem grave dados antes da confirmação.
7. Testar criação, cancelamento, reconexão, duplicidade de nomes e falhas de banco.

## Etapas de implementação
- Fase A: protótipo visual independente, sem gravar dados nem substituir o fluxo atual.
- Fase B: integração com o fluxo de primeiro acesso e persistência.
- Fase C: revisão de segurança, testes e documentação de instalação.

## Segurança e compatibilidade
- Não substituir arquivos centrais do vRoleplay sem preservar o fluxo atual.
- Não instalar dependências pagas ou recursos de terceiros sem verificar licença e compatibilidade.
- Não ativar a tela em produção até os testes da Fase B e C passarem.
- A interface deve funcionar em resoluções 4:3, 16:9 e ultrawide, com escala baseada na resolução.

## Status
Planejamento técnico registrado. A implementação deve começar pelo protótipo isolado e depois integrar o banco e o fluxo de primeiro acesso. O sistema ainda não está pronto para instalação em produção.
