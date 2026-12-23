# Laboratório MEKA CITY — modelos e HUD

## Objetivo

Preparar e validar recursos de terceiros sem alterar o servidor MTA que já funciona.

## 1. Newmodels v6 Red

- Projeto: https://github.com/Fernando-A-Rocha/mta-add-models
- Versão fixada pelo preparador: v6.0.1
- Licença: GPL-3.0
- Mínimo no meta.xml da tag v6.0.1: cliente e servidor `1.6.0-9.22649.0`.
- O recurso adiciona modelos de ped, veículo e objeto; não é um pacote de carros pronto.
- O script `tools/prepare-meka-lab.ps1` baixa a tag oficial e prepara a pasta de laboratório. Não substitui arquivos no servidor principal.

### Preparação no Windows

Na pasta raiz do repositório MEKA CITY, abrir PowerShell e executar:

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\prepare-meka-lab.ps1"
```

O destino será:

```
distribution/windows/MEKA_CITY_LAB/mods/deathmatch/resources/[meka-models]/newmodels_red/
```

Se a pasta já existir, o script para em vez de sobrescrever. O hash SHA-256 do ZIP baixado fica registrado em `ORIGEM-NEW-MODELS.txt`.

### Teste seguro

1. Faça uma cópia completa da pasta do servidor MTA para uma pasta de laboratório. Não use a pasta ativa.
2. Copie o resource preparado para a pasta `mods/deathmatch/resources/` dessa cópia.
3. Inicie a cópia do servidor e confira a versão com o comando `ver`.
4. No console do servidor, execute `refresh` e depois `start newmodels_red`.
5. Se o servidor recusar a versão mínima, pare o teste; não tente contornar `min_mta_version`.
6. Confira o log do servidor e o console F8 do cliente. O resource deve iniciar sem erros e o jogador deve conectar normalmente.
7. Só depois disso planeje adicionar um modelo de teste em IDs reservados e numa cópia separada do mapa.

**Não conceda ACL de Admin.** A tag v6.0.1 declara solicitação opcional de `function.fetchRemote` para o verificador de atualização. Não aprove direitos adicionais automaticamente; o teste inicial pode ser feito sem conceder Admin.

## 2. mradar — não integrar ainda

- Projeto: https://github.com/rifleh700/mradar
- Licença do repositório: MIT.
- `meta.xml` declara cliente mínimo `1.6.0-9.0`.
- O recurso redesenha radar, HUD, mira e mapa F11. Isso pode conflitar com o HUD e radar já controlados pela base `vrp`.
- O README oferece inglês, espanhol e russo, sem português brasileiro listado.
- Antes de testar, é necessário revisar a origem/licença das fontes incluídas e identificar quais scripts do `vrp` desenham ou escondem HUD/radar.

**Decisão:** manter mradar fora da pasta de recursos do laboratório por enquanto. Não iniciar junto com o `vrp` até a análise de conflito e localização ser concluída.

## Critérios para aprovação

- Resource inicia sem erro no MTA 1.6 instalado.
- Nenhum arquivo do servidor ativo foi alterado.
- Sem permissões ACL elevadas desnecessárias.
- Download dos clientes e sincronização de modelos funcionam.
- Não há conflito com os resources existentes.
- Licença e créditos acompanham qualquer redistribuição.

Status: preparação automatizada documentada; teste de execução depende de rodar a cópia de laboratório no PC Windows.
