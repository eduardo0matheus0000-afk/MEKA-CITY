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
4. confirmar que todos os 18 resources incluídos estão presentes e iniciam;
5. iniciar `vrp` somente depois das dependências;
6. registrar erros do console e corrigir um por vez.

## Próxima tarefa técnica

Criar uma cópia de distribuição com a árvore original preservada, colocar as categorias de resources dentro de `mods/deathmatch/resources/`, e adicionar um verificador que reporte dependências ausentes sem iniciar nem modificar o servidor. Não copiar arquivos de configuração/segredos de produção.
