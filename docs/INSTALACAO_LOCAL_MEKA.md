# MEKA CITY — instalação local dos recursos de teste

Este guia é para o servidor MTA:SA local, sem hospedagem paga.

## Recursos preparados
- `meka_spawn_test`: carrega o mapa de teste `noobspawn.map`.
- `meka_teleport`: adiciona o comando administrativo `/mspawn`, que leva o jogador à área do mapa de teste (interior 0, dimensão 0).

## 1. Copiar os recursos
Copie as pastas `meka_spawn_test` e `meka_teleport` para:

`server/mods/deathmatch/resources/`

Cada pasta deve conter seu próprio `meta.xml`. Não deixe uma pasta dentro da outra.

## 2. Garantir a permissão Admin
1. Pare o servidor antes de editar arquivos.
2. Faça uma cópia de segurança de `server/mods/deathmatch/acl.xml`.
3. Abra o `acl.xml` e localize o grupo existente `<group name="Admin">`.
4. Dentro desse grupo, confira se existe a linha abaixo. Se não existir, adicione-a antes do fechamento `</group>`:

`<object name="user.dubom" />`

5. Salve o arquivo e inicie o servidor novamente.
6. Entre no jogo e faça login com a conta `dubom`. O log deverá identificar o grupo Admin, não apenas Everyone.

Não crie um segundo grupo Admin e não apague as ACLs existentes.

## 3. Iniciar os recursos
No console do servidor, execute um comando por vez:

`refresh`

`start meka_spawn_test`

`start meka_teleport`

O console deve confirmar que cada recurso foi iniciado. Se disser que já está rodando, está tudo bem.

## 4. Testar no jogo
Depois de entrar e fazer login com uma conta que pertença ao grupo Admin, abra o chat e digite:

`/mspawn`

O personagem deve ser levado para perto de X=1400, Y=-1500, Z=20, onde fica a área do mapa de teste.

## Segurança
A senha usada durante o teste apareceu em uma mensagem compartilhada no chat. Troque-a por uma senha nova e forte antes de abrir o servidor para outras pessoas. Nunca publique a senha no GitHub.
