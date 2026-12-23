# Coleta de mods públicos — rodada 02

Atualizado em 22/12/2026.

## Nova seleção: viaturas e veículos brasileiros

### 1. Toyota Hilux 2019 da PMPA — candidato prioritário
Fonte: https://julioobrasileiromods.blogspot.com/2022/02/gta-sa-toyota-hilux-2019-da-pmpa.html

- Substitui o modelo original `copcarsf`.
- Arquivos anunciados: DFF 1,17 MB; TXD 538 KB.
- Créditos publicados: modelo American.gxt; rodas emexD; plotagem Keitama3D; giroflex Junior_Djjr; correções RetrKill0; melhorias/remoção VehFuncs Júlio O Brasileiro.
- A página orienta compartilhar o link da postagem ou do ShareMods.
- A página acessível não expôs o link efetivo do arquivo nesta coleta. Não baixar de espelhos aleatórios.
- Compatibilidade MTA: requer testar dependências e recursos de luzes. A remoção de VehFuncs declarada pelo editor reduz uma dependência, mas não prova compatibilidade completa com MTA.

### 2. Toyota Hilux SW4 PMESP — candidato secundário
Fonte: https://www.central-mods.com.br/2021/01/toyota-hilyxSW4-PMESP.html

- Substitui `copcarla`.
- DFF 644 KB; TXD 824 KB.
- Créditos: modelo American.gxt; correções LuanWrx0128; adaptação VehFuncs e giroflex RetrKill0 / Junior_Djjr.
- Exige VehFuncs segundo a publicação. Não integrar sem decidir se a dependência será incluída e testada.

### 3. Yosemite PMERJ e CORE — candidato secundário
Fonte: https://julioobrasileiromods.blogspot.com/search/label/Carros

- Substitui `fbiranch`.
- A página de listagem apresenta créditos e versão low-poly, mas não mostrou o tamanho nem o link direto nesta consulta.
- Verificar dependências e arquivo antes de aceitar.

### 4. Saveiro Surf Fixa + Som — candidato de carro civil
Fonte: https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-surf-fixasom-by-homer.html

- ID informado: 605.
- A postagem de +Homer declara que liberou o trabalho para uso em servidores, permitindo colocar a logo do servidor, desde que os créditos sejam mantidos.
- Download informado pela página: https://www.mediafire.com/file/ov7kkmt5y47bx3h/%5BCarro%5DSaveiroSurf.zip
- Não foi baixado nesta rodada; é uma boa primeira opção para integração quando o ZIP estiver acessível.

### 5. Saveiro G7 — candidato civil
Fonte: https://www.mtabrasil.com.br/2018/08/saveiro-g7.html

- Download anunciado: https://www.mediafire.com/file/ve279ykzuedkje2/%5BVeiculo%5DSaveiroG7.zip
- Página atribui o conteúdo a [M]ister, mas o modelo-base e a permissão de redistribuição não estão claros.
- Aguardando inspeção do ZIP.

## Infraestrutura de instalação confirmada por documentação

ModLoader Reborn:
- Projeto: https://github.com/Fernando-A-Rocha/mta-modloader-reborn
- Release atual encontrado: v1.2.2, publicado em 18/09/2024.
- README confirma que os arquivos DFF/TXD/COL são colocados na pasta `mods` do resource e aplicados automaticamente aos jogadores.
- Aceita nomes de modelo GTA SA ou IDs numéricos; para veículos, DFF/TXD são suportados.
- A documentação alerta que colisões COL devem ser arquivos de colisão individuais.
- É um carregador, não contém carros.
- A versão é antiga o bastante para exigir teste em nosso MTA 1.6 antes de produção.

## Critério de prioridade atualizado

1. Saveiro Surf + Som: publicação declara liberação para uso em servidores com créditos.
2. Hilux PMPA: bons créditos e tamanho baixo; falta recuperar o download correto e testar.
3. Hilux SW4 PMESP: depende de VehFuncs, portanto exige análise adicional.
4. Saveiro G7: falta esclarecer autoria do modelo-base.

## Estado real

Nesta rodada, fontes e detalhes técnicos foram identificados, mas nenhum ZIP de veículo foi baixado ou integrado. Os links acima são os endereços publicados pelas páginas de origem. Não tratar candidatos como instalados.

## Próximo passo operacional

No PC Windows, quando estiver disponível, baixar primeiro Saveiro Surf e Hilux PMPA a partir das páginas originais, executar o inventário ZIP read-only, conferir DFF/TXD/arquivos Lua/meta.xml, mapear IDs e testar em uma cópia do servidor. Nunca conceder ACL Admin a carregadores ou mods desconhecidos.
