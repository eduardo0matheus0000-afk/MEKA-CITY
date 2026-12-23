# Laboratório MEKA CITY — modelos e HUD

## Objetivo

Preparar e validar recursos de terceiros sem alterar o servidor MTA que já funciona.

## 1. Newmodels v6 Red

- Projeto: https://github.com/Fernando-A-Rocha/mta-add-models
- Versão fixada pelo preparador: v6.0.1
- Licença: GPL-3.0
- Mínimo no meta.xml da tag v6.0.1: cliente e servidor `1.6.0-9.22649.0`.
- O recurso adiciona modelos de ped, veículo e objeto; não é um pacote de carros pronto.
- Preparador: `tools/prepare-meka-lab.ps1`.

### Preparação no Windows

Na raiz do repositório MEKA CITY, executar:

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\prepare-meka-lab.ps1"
```

Destino: `distribution/windows/MEKA_CITY_LAB/mods/deathmatch/resources/[meka-models]/newmodels_red/`.

Se o destino já existir, o script para sem sobrescrever. O hash SHA-256 fica registrado em `ORIGEM-NEW-MODELS.txt`.

## 2. Modloader Reborn — substituição automática de modelos

- Projeto oficial: https://github.com/Fernando-A-Rocha/mta-modloader-reborn
- Versão fixada nesta preparação: **v1.2.2**, publicada em 18/09/2024.
- Licença declarada no repositório: **GPL-3.0**.
- O `meta.xml` declara mínimo MTA **1.6.0-9.22505.0** para cliente e servidor.
- Reconhece arquivos DFF/TXD/COL na pasta `mods`, inclusive subpastas, e associa os nomes/IDs aos modelos GTA:SA. Suporta substituição de veículos, skins e objetos.
- Não é um painel de seleção individual do jogador; aplica os modelos definidos pelo servidor a todos os jogadores.
- O `meta.xml` solicita `general.ModifyOtherObjects`. A análise do código indica que essa permissão é consultada ao verificar arquivos que pertencem a outros resources. Para o teste inicial, manter todos os modelos dentro da pasta do próprio resource e **não conceder essa ACL**. Não conceder Admin.
- O recurso carrega os modelos em lotes no cliente; testar tempo de download, FPS, colisões e conflitos com modelos que o `vrp` ou outros resources já substituam.

### Preparação no Windows

Na raiz do repositório MEKA CITY, executar:

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\prepare-meka-modloader-reborn.ps1"
```

Destino: `distribution/windows/MEKA_CITY_LAB/mods/deathmatch/resources/[meka-models]/modloader_reborn/`.

O script baixa a tag oficial v1.2.2, confere a versão interna e o `min_mta_version`, calcula SHA-256 e registra a origem. Se o destino já existir, interrompe sem sobrescrever. A licença é mantida na pasta do laboratório.

### Teste seguro

1. Faça uma cópia completa da pasta do servidor MTA para um laboratório. Não use a pasta ativa.
2. Copie o resource preparado para `mods/deathmatch/resources/` da cópia.
3. Inicie o servidor de laboratório e confira a versão com `ver`.
4. No console do servidor, execute `refresh` e depois `start modloader_reborn`.
5. Não aprove `general.ModifyOtherObjects` nem qualquer ACL de Admin para o teste básico.
6. Comece com um único modelo de teste, com DFF/TXD/COL obtidos legalmente e compatíveis; valide cliente, log, colisão, visual e desempenho.
7. Se a versão mínima falhar, pare e atualize o MTA de laboratório; não remova o requisito do `meta.xml`.

**Limite importante:** Modloader Reborn substitui modelos originais por ID/nome. Para adicionar veículos/skins com IDs novos, avaliar Newmodels v6 Red em teste separado. Não iniciar os dois loaders juntos até definir quais IDs cada um controla e testar conflitos.

## 3. mradar — não integrar ainda

- Projeto: https://github.com/rifleh700/mradar
- Licença do repositório: MIT.
- `meta.xml` declara cliente mínimo `1.6.0-9.0`.
- O recurso redesenha radar, HUD, mira e mapa F11. Isso pode conflitar com o HUD e radar já controlados pela base `vrp`.
- O README oferece inglês, espanhol e russo, sem português brasileiro listado.
- Antes de testar, é necessário revisar a origem/licença das fontes incluídas e identificar quais scripts do `vrp` desenham ou escondem HUD/radar.

**Decisão:** manter mradar fora da pasta de recursos do laboratório por enquanto.

## Critérios para aprovação

- Resource inicia sem erro no MTA 1.6 instalado.
- Nenhum arquivo do servidor ativo foi alterado.
- Sem permissões ACL elevadas desnecessárias.
- Download dos clientes e sincronização de modelos funcionam.
- Não há conflito com os resources existentes.
- Licença e créditos acompanham qualquer redistribuição.

Status: os preparadores foram criados no GitHub. A preparação dos arquivos e o teste de execução ainda dependem de rodar os scripts no PC Windows.
