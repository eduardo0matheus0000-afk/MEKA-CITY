# Auditoria da base MTA — dependências e destino

## Resultado da inspeção de `vrp/meta.xml`

A base `vrp` é um único resource MTA, com um `meta.xml` extenso (3.620 linhas) que declara os scripts internos e 18 dependências externas por `<include>`. Portanto, NÃO se deve dividir `vrp/client`, `vrp/server` e `vrp/shared` em resources diferentes: esses diretórios são partes internas do mesmo resource.

### Dependências declaradas diretamente

O `vrp/meta.xml` solicita estes resources:

- `exo_maps`
- `bone_attach`
- `reload`
- `helicopterrope`
- `heligrab`
- `Bloom`
- `Contrast`
- `Detail`
- `RoadShine`
- `SkyBox`
- `DoF`
- `VehicleReflections`
- `Water`
- `WetRoads`
- `SnowFlakes`
- `SnowGround`
- `Weapon_Attach`
- `superman`

A presença de um nome no `<include>` significa que o resource precisa existir e estar disponível para iniciar junto do resource dependente. A lista não prova, sozinha, que todos esses resources estejam completos ou compatíveis; cada um ainda precisa ter seu próprio `meta.xml` e arquivos.

## Resultado da conferência física no GitHub

Conferência feita nos diretórios e nos arquivos `meta.xml` de cada resource:

| Nome exigido pelo `vrp` | Caminho encontrado | `meta.xml` | Situação |
|---|---|---|---|
| `exo_maps` | `[maps]/exo_maps/` | Presente | Encontrado; o campo interno `info name` diz `miami_map`, mas o nome do resource é o da pasta (`exo_maps`) |
| `bone_attach` | `[deps]/bone_attach/` | Presente | Encontrado |
| `reload` | Não localizado nas categorias inspecionadas | Ausente | **Bloqueador: localizar a dependência original ou confirmar se a referência pode ser removida** |
| `helicopterrope` | `[deps]/helicopterrope/` | Presente | Encontrado |
| `heligrab` | `[deps]/heligrab/` | Presente | Encontrado |
| `Bloom` | `[shader]/Bloom/` | Presente | Encontrado |
| `Contrast` | `[shader]/Contrast/` | Presente | Encontrado |
| `Detail` | `[shader]/Detail/` | Presente | Encontrado |
| `RoadShine` | `[shader]/RoadShine/` | Presente | Encontrado |
| `SkyBox` | `[shader]/SkyBox/` | Presente | Encontrado |
| `DoF` | `[shader]/DoF/` | Presente | Encontrado |
| `VehicleReflections` | `[shader]/VehicleReflections/` | Presente | Encontrado |
| `Water` | `[shader]/Water/` | Presente | Encontrado |
| `WetRoads` | `[shader]/WetRoads/` | Presente | Encontrado |
| `SnowFlakes` | `[shader]/SnowFlakes/` | Presente | Encontrado |
| `SnowGround` | `[shader]/SnowGround/` | Presente | Encontrado |
| `weapon_attach` | `[deps]/weapon_attach/` | Presente | Corrigido: o include em `vrp/meta.xml` agora usa o nome exato da pasta |
| `superman` | `[deps]/superman/` | Presente | Encontrado |

**Resumo atualizado:** 17 dependências têm diretório e `meta.xml` encontrados com nome compatível; `reload` não foi localizado. O include `Weapon_Attach` foi corrigido para `weapon_attach` em `vrp/meta.xml`. A árvore completa do repositório atual (4.446 entradas, sem truncamento) não contém pasta nem arquivo chamado `reload`; a árvore upstream também não contém `[deps]/reload`. Dentro de `vrp/meta.xml`, a palavra `reload` aparece somente na linha do próprio `<include resource="reload"/>`, sem outras declarações no manifesto. Ainda assim, não removi o include automaticamente: antes é preciso conferir o código Lua para descartar chamadas dinâmicas a esse resource e então testar a inicialização. Não vamos inventar um resource substituto. Esta é uma verificação de presença, não um teste de inicialização ou compatibilidade.

A pasta `[deps]` também contém outros resources auxiliares (por exemplo, `admin_exo`, `camera_tool`, `realdriveby_exo`, `shader_tex_names` e `stage`). Eles devem ser avaliados conforme o uso pela base, mesmo quando não aparecem como include direto.

## Onde os diretórios atuais do repositório devem ficar

| Origem no repositório | Destino dentro de `mods/deathmatch/resources/` |
|---|---|
| `vrp/` | `vrp/` |
| `[deps]/` | `[deps]/` |
| `[maps]/` | `[maps]/` |
| `[shader]/` | `[shader]/` |
| `[testing]/` | Não instalar no servidor principal; manter em ambiente de testes |
| `meka_spawn_test/` | Somente ambiente de testes |
| `meka_teleport/` | Somente ambiente de testes, após revisão |

**Atenção:** os nomes dos resources incluídos são sensíveis à correspondência do nome da pasta. Não renomear `Bloom`, `exo_maps`, `bone_attach` etc. sem alterar e testar as referências no `meta.xml`.

## Dependências externas e banco de dados

O resource principal carrega classes de armazenamento SQL/MySQL e classes de integração opcional (por exemplo, TeamSpeak e Sentry). O repositório também contém `vrp/tables.sql` e configuração Docker/MariaDB na raiz. Isso indica que a base exige preparação de banco/configuração antes de iniciar; não é uma instalação vanilla plug-and-play.

Antes da primeira inicialização integrada:
1. identificar a configuração efetiva de conexão MySQL/MariaDB;
2. preparar banco vazio de teste e importar o schema/migrações conforme documentação da base;
3. verificar a versão de MTA exigida pelo `meta.xml`;
4. resolver a referência antiga `reload` e confirmar que os 18 includes estão corretos;
5. iniciar `vrp` somente depois das dependências e do banco de teste;
6. registrar erros do console e corrigir um por vez.

## Próxima tarefa técnica

Criar uma cópia de distribuição com a árvore original preservada, colocar as categorias de resources dentro de `mods/deathmatch/resources/`, e adicionar um verificador que reporte dependências ausentes sem iniciar nem modificar o servidor. Não copiar arquivos de configuração/segredos de produção.
