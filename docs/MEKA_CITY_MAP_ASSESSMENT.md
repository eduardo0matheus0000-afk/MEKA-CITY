# MEKA CITY — Avaliação inicial do mapa

## Resultado da inspeção

A base herdada ainda não é um mapa de São Paulo. O resource `[maps]/exo_maps` contém vários mapas e interiores posicionados no mundo original de GTA: San Andreas.

Evidências verificadas no repositório:

- `[maps]/exo_maps/meta.xml` carrega dezenas de arquivos `.map`, incluindo spawn, prefeitura, hospital/resgate, delegacia, facções, concessionárias, empregos, bancos, prisão e outros interiores.
- `[maps]/exo_maps/noobspawn.map` contém objetos em coordenadas como X=1458 e Y=-1622, região do mapa original de Los Santos.
- `[maps]/exo_maps/removals.lua` remove objetos do mundo original em coordenadas de San Andreas. Portanto, substituir o mapa-base sem revisar essas remoções pode deixar buracos, objetos duplicados ou construções incompatíveis.
- O próprio `meta.xml` identifica o pacote como `miami_map`, mas isso não significa que seja um mapa completo de Miami ou de São Paulo.

## Candidato encontrado para avaliação

Foi localizada uma publicação antiga chamada **MTA SA: AV. PAULISTA SÃO PAULO**, publicada no MTA Brasil em 29/01/2020 e atribuída a P4nda Mapper:

- Página: https://www.mtabrasil.com.br/2020/01/mta-saavpaulista-sao-paulo.html
- A página apresenta um link de download, mas a publicação é antiga e há comentários questionando a atribuição/autoria.
- Ainda não foi possível confirmar licença, autorização de redistribuição, integridade do arquivo, dependências, colisões ou compatibilidade com a base MEKA CITY.

**Decisão:** não importar esse arquivo para o servidor até confirmar autoria/licença e inspecionar o conteúdo. Não queremos incorporar conteúdo de procedência duvidosa ao projeto.

## Estratégia técnica recomendada

1. Preservar o mapa herdado enquanto a alternativa não estiver validada.
2. Buscar um mapa-base completo de São Paulo com autoria e permissão de uso verificáveis.
3. Se não houver um pacote completo com licença clara, montar a cidade por módulos compatíveis com MTA, começando por um distrito-piloto.
4. Manter cada distrito em resource separado, com `meta.xml` próprio, para facilitar testes e remoção.
5. Mapear as coordenadas dos pontos essenciais do modo de jogo antes de mover spawn, prefeitura, hospital, delegacia, garagens, empregos e lojas.
6. Validar colisões, objetos, interiores, streaming, desempenho e dependências antes de ativar o novo mapa.

## Distritos planejados

- Centro
- Zona Norte
- Zona Sul
- Zona Leste
- Zona Oeste
- Rodovias e periferia

Esses nomes são o planejamento da MEKA CITY, não áreas já construídas.

## Próxima entrega

Montar uma matriz de compatibilidade dos mapas candidatos e selecionar uma opção com origem/licença verificáveis. Nenhum mapa externo será instalado automaticamente apenas porque há um botão de download disponível.


## Segunda rodada — mapas prontos da comunidade MTA

### Candidato A: Custom City Island (Reiko)
- Página oficial: https://community.multitheftauto.com/index.php?id=18661&p=resources&s=details
- Tópico original: https://forum.multitheftauto.com/topic/134496-map-custom-city-island-free-download/
- Autor identificado: Reiko; publicado em 22/02/2022.
- O autor declara que o mapa é aberto à comunidade e pode ser usado em qualquer gamemode. Pede que os arquivos não sejam republicados em outros sites; compartilhar a página oficial é permitido.
- Conteúdo declarado: 1.622 objetos, aeroporto, praias, pontes, docas, fábricas, bombeiros, hospital, posto, estacionamento, delegacia, restaurantes, área comercial, arranha-céus, subúrbio e armazéns.
- Instalação descrita: resource `Custom-City-LS` na pasta de resources do servidor.
- Coordenadas: X=2904, Y=-792, Z=11.

**Avaliação MEKA CITY:** candidato promissor para região extra/piloto ou referência de estruturas, mas não é São Paulo e não substitui diretamente o mapa principal. Antes de importar, baixar pela página oficial e inspecionar ZIP, `meta.xml`, mapas, texturas, colisões, scripts e coordenadas. Não republicar o pacote; manter créditos e link do autor.

### Candidato B: MTA Vice City (BlueEagle12)
- Repositório: https://github.com/BlueEagle12/MTA-Vice-City
- Conversão do mapa completo de Vice City para MTA:SA, com ruas, edifícios, água e objetos ambientais.
- Exige EagleLoader para carregamento dinâmico de modelos/texturas.
- README consultado não apresenta licença explícita; repositório é muito grande (mais de 400 MB na listagem consultada).

**Avaliação:** não integrar agora. É uma cidade completa, mas não representa São Paulo, exige dependência adicional e ainda precisa de licença confirmada.

### Candidato C: MTA Liberty City (BlueEagle12)
- Repositório: https://github.com/BlueEagle12/MTA-Liberty-City
- Conversão de Liberty City com três ilhas, ruas, pontes, água e cenário.
- Exige EagleLoader e Radar_Core.
- README consultado não apresenta licença explícita.

**Avaliação:** não integrar agora. Manter apenas como referência técnica até esclarecer licença e dependências.

### Candidato D: Avenida Paulista — MTA Brasil
- Página: https://www.mtabrasil.com.br/2020/01/mta-saavpaulista-sao-paulo.html
- Publicação de 2020 atribuída a P4nda Mapper, mas há comentários questionando a autoria/créditos.
- Licença ou autorização de redistribuição não confirmadas.

**Avaliação:** manter em quarentena; não importar até confirmar procedência e permissão.

## Decisão da rodada
1. Melhor candidato com permissão de uso declarada e origem identificada: **Custom City Island**, somente como região extra/piloto, não como mapa final de São Paulo.
2. Vice City e Liberty City ficam como referências técnicas, sem integração.
3. Avenida Paulista continua bloqueada por dúvida de autoria/licença.
4. Nenhum arquivo externo foi copiado para o repositório nesta rodada. Próxima etapa: obter o ZIP do candidato A pela página oficial e fazer inspeção estática.
5. Preservar o mapa atual até haver alternativa testada e compatível.


## Direcionamento atualizado — Los Santos completa com melhorias de RP

O objetivo confirmado é manter **a cidade original de Los Santos inteira** como mundo principal e aplicar melhorias de Roleplay sobre ela. Não usar uma ilha isolada nem trocar a cidade por Vice City/Liberty City.

### Candidato avaliado: GTASA-Los-Santos-v2
- Repositório: https://github.com/game-model-mapping/GTASA-Los-Santos-v2
- README declara que a região de Los Santos foi revisada para servidores Roleplay e que o projeto usa Assetify Library.
- Inspeção da árvore Git: 93 entradas no total (64 arquivos e 29 diretórios); contém README, duas cenas `LPW_Bolge_1` e `LPW_Bolge_2` com TXD, DFF, COL e texturas, além de um script `removeWorldModel`.
- Não contém uma licença explícita na raiz/árvore examinada.
- A instalação exige Assetify Library.
- O conteúdo encontrado demonstra um pacote de cenas/modelos e remoções do mapa original, mas não comprova que seja uma revisão integral de todos os bairros de Los Santos. O README não lista distritos cobertos nem descreve o escopo das duas cenas.

**Decisão:** candidato para inspeção visual e técnica, mas NÃO aprovado como mapa completo e NÃO importar ainda. Exigir confirmação de licença/autorização, versão compatível da Assetify Library, análise das duas cenas, posições/colisões e comparação visual da cobertura.

### Referências adicionais
- `LS Upgrade 1` (tankists, 2021): pacote de mapeamentos adicionais para Roleplay em torno de Los Santos, com trailer park, casas, mercado, hotéis, garagem, oficina e armazéns. É expansão de locais, não substituição completa da cidade. Página: https://forum.multitheftauto.com/topic/132437-ls-upgrade-1/
- MTA Roleplay (servidor comunitário): descreve uso de objetos e NPCs adicionais no mapa de Los Santos, mas não disponibiliza publicamente um pacote completo para instalação. Página: https://mtaroleplay.com/page/about/

### Direção de implementação
1. Manter o mapa-base original de Los Santos.
2. Preservar os mapas e interiores existentes em `[maps]/exo_maps` até mapear sobreposições.
3. Buscar pacotes comunitários de expansão por distrito/área, com licença e arquivos disponíveis.
4. Integrar os pacotes em resources separados e validar colisões, remoções do mundo, interiores e coordenadas.
5. Não substituir a cidade inteira por uma conversão parcial apresentada como "full map".

Nenhum pacote externo foi instalado nesta etapa.


## Terceira rodada — pacotes de expansão para Los Santos original

Objetivo mantido: **Los Santos original inteira como mapa principal**, com melhorias comunitárias instaladas em camadas. Nenhum mapa de outra cidade será usado como substituto.

### Candidato 1: LS Upgrade 1 — tankists
- Tópico do autor: https://forum.multitheftauto.com/topic/132437-ls-upgrade-1/
- Download anunciado pelo autor: https://www.mediafire.com/file/12w5wag9r5go3q0/ls-upgrade.rar/file
- Publicação de 08/09/2021.
- O autor descreve mapeamentos adicionais para servidores Roleplay em torno de Los Santos: trailer park e casas, mercado, hotéis alugáveis, território inacabado, garagem, serviço automotivo e armazéns.
- É uma expansão de pontos específicos, não um mapa completo.
- **Status:** candidato prioritário para inspeção do pacote e compatibilidade MTA. Ainda não baixado nem instalado; verificar arquivos, meta.xml, autoria, permissões, objetos e colisões antes da integração.

### Candidato 2: Realistic San Andreas — Part 1 Los Santos (_AnGr_)
- Página: https://libertycity.net/files/gta-san-andreas/85826-realistic-san-andreas-part-1-los-santos.html
- Publicado em 11/04/2015; arquivo indicado com 3,31 MB e autor identificado.
- O autor descreve pelo menos 150 objetos adicionais concentrados no Ghetto e em áreas comerciais: bancos, lixeiras, cestas de basquete, outdoors e pequenos parques.
- O projeto foi pensado em partes para dar realismo ao mapa do estado; não é uma cobertura completa de Los Santos.
- A página o classifica como multiplayer GTA SA, mas não prova compatibilidade direta com o formato resource MTA.
- **Status:** candidato secundário. Exige inspeção/conversão para resource MTA e confirmação de licença/permissão de uso em servidor.

### Candidato 3: LS Police Department — EfsaneALbayraK
- Página oficial MTA: https://community.multitheftauto.com/index.php?id=18178&p=resources&s=details
- Mapeamento localizado em frente à delegacia LSPD; o autor cita Roleplay/Freeroam.
- **Status:** possível complemento pontual, não mapa geral. Conferir versão e colisões.

### Candidato 4: Shopping RP com elevador — Meneses
- Página MTA Brasil: https://www.mtabrasil.com.br/2019/12/mapa-shopping-rp-com-elevador.html
- Prédio de seis andares com banco, autoescola, loja de skins, academia, conveniência e dormitórios, perto da pista de skate/hospital de Los Santos.
- O post descreve arquivos editáveis e sistema de elevador separado.
- **Status:** complemento interessante para centro comercial/serviços, mas a publicação é antiga; link e autorização de uso precisam ser verificados.

### Candidato 5: GTASA-Los-Santos-v2
- Mantido como candidato de maior abrangência declarada, porém a inspeção anterior encontrou apenas duas cenas Assetify (LPW_Bolge_1 e LPW_Bolge_2), sem comprovação de cobertura integral de todos os bairros e sem licença explícita.
- **Status:** não aprovado para instalação até confirmar escopo, licença e dependência.

### Itens descartados ou não compatíveis
- `RP-Server with many objects` (377,64 MB): listado em categoria multiplayer de GTA SA, mas a descrição usa arquivos Pawn/SA-MP e não confirma resource MTA. Não importar diretamente.
- `HQ Los Santos Custom Territory Mapping Pack [SA-MP]`: explicitamente destinado a SA-MP/Modloader, não a MTA. Não importar sem conversão e permissão.
- `MTA:SA [RACE] +100 Map Pack`: pacote voltado a pistas de corrida, não a melhorias de cidade/Roleplay.
- `MapTogether`: ferramenta de edição que requer Windows e GTA SA instalado; não é pacote de mapa pronto e não atende à execução atual pelo GitHub.

### Conclusão da rodada
Ainda não foi encontrado um único pacote gratuito, com licença clara e compatibilidade MTA comprovada, que entregue Los Santos inteira já reformulada. A abordagem mais sólida é combinar expansões comunitárias por região sobre o mapa original, após inspeção individual. O primeiro pacote a tentar validar é **LS Upgrade 1**, por ser explicitamente feito para Roleplay em Los Santos e cobrir várias áreas úteis.

Nenhum arquivo de terceiros foi instalado ou copiado para o servidor nesta rodada.
