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


## Quarta rodada — prioridade para a comunidade brasileira (PT-BR)

A pesquisa passa a priorizar publicações brasileiras, instruções em português e recursos feitos especificamente para MTA:SA. Los Santos original continua como mundo principal; os itens abaixo são módulos de melhoria.

### Recursos brasileiros encontrados

1. **MAPA MECÂNICA V5 — Creidos Bigs Community**
   - https://mtaresources.com.br/resource/17
   - Modelagem de mecânica em Los Santos, anunciada como otimizada e leve.
   - **Status:** prioridade para inspeção; confirmar autoria, licença, arquivos e dependências.

2. **MAPA HOSPITAL V2**
   - https://www.mtaresources.com.br/resource/7-mapa-hospital-v2
   - Hospital em Los Santos.
   - **Status:** comparar com o hospital existente em `exo_maps`; evitar duplicação.

3. **Mapa Oficina LS — [M]ister**
   - https://www.mtabrasil.com.br/2022/05/mapa-oficina-ls.html
   - Oficina em Los Santos; publicação menciona portões controlados por ACL.
   - **Status:** inspecionar scripts e permissões antes de usar.

4. **Mapa modelado — Concessionária**
   - https://www.mtabrasil.com.br/2020/03/mapa-modelado-concessionaria.html
   - Concessionária perto da praia de Los Santos.
   - **Status:** validar download, arquivos e coordenadas.

5. **Mapa modelado — Fleeca Bank**
   - https://www.mtabrasil.com.br/2020/03/mapa-modelado-fleeca-bank.html
   - Banco perto da pista de skate; publicação menciona script opcional.
   - **Status:** inspecionar e manter scripts separados.

6. **Shopping RP com elevador — Meneses**
   - https://www.mtabrasil.com.br/2019/12/mapa-shopping-rp-com-elevador.html
   - Seis andares: banco, autoescola, loja de roupas, academia, conveniência e dormitórios.
   - **Status:** verificar dependências e elevador.

7. **Favela para Roleplay — DaddyMapper**
   - https://www.mtabrasil.com.br/2021/01/mtasa-mapa-favela.html
   - Mapa de favela com autor identificado e vídeo demonstrativo.
   - **Status:** conferir localização, colisões e permissões.

8. **Favela com base do PCC**
   - https://www.mtabrasil.com.br/2023/02/favela-com-base-do-pcc.html
   - Publicação descreve favela de grande porte e base de porte médio.
   - **Status:** conferir coordenadas antes de considerar.

9. **Favela para Roleplay**
   - https://www.mtabrasil.com.br/2022/02/favela-pra-roleplay.html
   - Casas, base privada, spawns e arquivos adicionais de skins/veículo.
   - **Status:** separar mapa, scripts e modelos adicionais.

10. **Mapa modelado — Mercado**
    - https://www.mtabrasil.com.br/2020/03/mapa-modelado-mercado.html
    - Mercadinho em Los Santos, perto da pizzaria do CJ.
    - **Status:** candidato para inspeção.

11. **Mapa Respawn HP Los Santos**
    - https://www.mtabrasil.com.br/2019/04/mapa-respawn-hp-los-santos.html
    - Pequeno mapeamento no segundo hospital.
    - **Status:** baixa prioridade; pode conflitar com hospitais/spawns existentes.

12. **Mapa DP RP — MapperCity**
    - https://www.mtabrasil.com.br/2020/04/mtasa-mapa-dp-rp.html
    - Complemento em frente ao departamento policial; comentários na página indicam link indisponível.
    - **Status:** não priorizar até localizar download funcional.

13. **Praça em frente à delegacia**
    - https://www.mtabrasil.com.br/2021/04/mapa-praca-em-frente-delegacia-de-los.html
    - A publicação indica arquivo leve e vídeo demonstrativo.
    - **Status:** conferir senha, download e dependências.

14. **Delegacia V3 / Hospital LS / Job Center / Estacionamento**
    - Catálogo: https://www.mtaresources.com.br/resources?category=mapas&page=6
    - O catálogo brasileiro lista várias versões de mapas úteis para RP.
    - **Status:** fazer triagem individual, não importar o catálogo inteiro.

### Alertas e plano de validação
- Publicações antigas podem ter links externos expirados, senhas de extração ou permissões pouco claras.
- Não conceder ACL administrativa a recursos desconhecidos.
- Não executar scripts de banco, portões, elevadores, spawns ou ACL sem revisão.
- Inspecionar ZIP/RAR, `meta.xml`, XML, Lua, TXD/DFF/COL, dependências, coordenadas, colisões e chamadas a `removeWorldModel`.
- Comparar cada pacote com `[maps]/exo_maps` para evitar objetos duplicados.

### Prioridade MEKA CITY
1. Mecânica V5 e Oficina LS.
2. Hospital LS, escolhendo apenas um pacote compatível.
3. Delegacia e praça da DP.
4. Concessionária, banco e mercado.
5. Shopping RP e Job Center.
6. Uma favela/base de facção, após validar localização e equilíbrio.

**Decisão:** priorizar a comunidade brasileira e materiais em português. Nenhum pacote foi instalado ainda; a próxima etapa é inspecionar um pacote de cada vez, começando pela mecânica V5 e Oficina LS. O mapa original e os resources atuais permanecem preservados.


## Quinta rodada — inspeção de acesso aos downloads brasileiros

A inspeção foi iniciada pelas duas prioridades: Mecânica V5 e Oficina LS.

### MAPA MECANICA V5 — Creidos Bigs Community
- Página consultada: https://mtaresources.com.br/resource/17
- A página confirma que é um mapa de mecânica em Los Santos, anunciado como otimizado e leve.
- A página pública não expõe diretamente o ZIP: a ação disponível exige entrar com Discord.
- **Resultado:** conteúdo interno ainda não inspecionado. Não é possível confirmar meta.xml, coordenadas, scripts, modelos, dependências, licença ou compatibilidade apenas pela página.
- **Decisão:** manter como candidato, sem baixar/instalar por enquanto. A versão V6 também aparece no catálogo e deverá ser comparada antes de escolher uma versão.

### MAPA Oficina LS — [M]ister
- Página consultada: https://www.mtabrasil.com.br/2022/05/mapa-oficina-ls.html
- A publicação descreve uma oficina construída em Los Santos, com portão principal e portão da garagem controlados por ACL/comando.
- O link de download aponta para mapa_oficina_ls.zip, hospedado pelo próprio site MTA Brasil.
- A tentativa de obter o ZIP pelo ambiente de inspeção não foi concluída; portanto, o conteúdo do arquivo permanece não verificado.
- A própria publicação alerta para não conceder privilégios administrativos a mods desconhecidos, especialmente compilados.
- **Resultado:** candidato com página e autoria identificadas, mas scripts, ACL, coordenadas, licença e integridade do ZIP ainda não inspecionados.
- **Decisão:** não instalar até obter o arquivo e revisar seu conteúdo.

### Hospital V2 — alternativa brasileira
- Página consultada: https://www.mtaresources.com.br/resource/7-mapa-hospital-v2
- A página confirma um mapa hospitalar em Los Santos, mas também exige acesso via Discord para a ação de download.
- **Resultado:** pacote não inspecionado; comparar com os hospitais existentes em [maps]/exo_maps antes de qualquer escolha.

### Conclusão técnica
A existência de uma página de recurso e de um botão de download não comprova a segurança ou compatibilidade do pacote. Os dois downloads prioritários ainda não puderam ser obtidos pelo ambiente de inspeção; por isso, nenhum ZIP foi aberto, nenhum script foi executado e nenhum arquivo externo foi copiado para o servidor.

**Próximo passo:** continuar a triagem em fontes brasileiras com download público e arquivos acessíveis, priorizando resources MTA com meta.xml e scripts em texto legível. Manter o mapa original e os resources atuais intactos.


## Sexta rodada — triagem ampliada de recursos brasileiros

Nova consulta ao catálogo MTA Resources e ao MTA Brasil encontrou módulos adicionais para Los Santos. As páginas públicas foram verificadas, mas os pacotes ainda não foram abertos.

### Catálogo MTA Resources
- **MAPA MECANICA MTA** — https://www.mtaresources.com.br/resource/71-mapa-mecanica-mta — listado como mecânica em Los Santos; página de detalhe exige entrar na conta para liberar a ação de download.
- **MAPA MECANICA V5** — https://mtaresources.com.br/resource/17 — permanece candidato, mas a página exige login para a ação de download. Comparar com V6 e outros mapas antes de selecionar uma única mecânica.
- **MAPA HOSPITAL EM LS V7** — https://www.mtaresources.com.br/resource/228-mapa-hospital-em-ls-v7-mta-sa — página descreve hospital moderno para RP; download exige login.
- **MAPA DELEGACIA** — https://www.mtaresources.com.br/resource/163-mapa-delegacia — página descreve delegacia moderna para RP; download exige login.
- **MAPA CONCESSIONÁRIA** — https://www.mtaresources.com.br/resource/165-mapa-concessionaria — página descreve concessionária para RP; download exige login.
- **Mapa Banco MTA:SA** — https://www.mtaresources.com.br/resource/221-mapa-banco-mtasa — página descreve banco para RP; requer inspeção do arquivo antes de uso.
- O catálogo também lista Job Center, estacionamento, hospital, delegacia V1/V2/V3, base dos bombeiros, loja de roupas, oficina automotiva V2, estacionamento LS e mapas de lojas de assalto.

### MTA Brasil — downloads públicos identificados, mas ainda não baixados
- **Concessionária modelada** — https://www.mtabrasil.com.br/2020/03/mapa-modelado-concessionaria.html — a página identifica local em Los Santos perto da praia, diz que há arquivos adicionais removíveis e disponibiliza link para ZIP. O link direto identificado é https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mapa_modelado_concessionaria_1.zip; a tentativa de download pela ferramenta falhou.
- **Mercado modelado** — https://www.mtabrasil.com.br/2020/03/mapa-modelado-mercado.html — local descrito perto da pizzaria do CJ; a página informa senha de extração na descrição do vídeo. O link direto identificado é https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mapa_modelado_mercado.zip; a tentativa de download pela ferramenta falhou.
- **Fleeca Bank** — https://www.mtabrasil.com.br/2020/03/mapa-modelado-fleeca-bank.html — banco próximo à pista de skate; a publicação informa script opcional e senha de extração na descrição do vídeo. Não baixar/usar o script sem revisão.
- A concessionária da loja MTA Brasil https://site.mtabrasil.com.br/loja/produto/visualizar/798-concessionaria-em-los-santos é paga (R$ 15 na página consultada), então fica fora do escopo gratuito atual.

### Decisão desta rodada
1. Ampliar a lista de candidatos brasileiros: concessionária, mercado, banco, hospital, delegacia, Job Center, bombeiros e estacionamento.
2. Não tratar contagem de visualizações/downloads ou o rótulo de "download seguro" do portal como prova de segurança, autoria, licença ou compatibilidade.
3. As páginas do catálogo MTA Resources exigem login para liberar downloads; não foi possível inspecionar ZIPs por essa via.
4. Os ZIPs antigos do MTA Brasil foram identificados, mas o download direto falhou no ambiente. Não foram abertos nem copiados para o repositório.
5. Manter os recursos existentes e o mapa original intactos. Próxima prioridade: obter arquivos de fontes com acesso direto, licença/autorização clara e conteúdo inspecionável; começar pelos mapas de concessionária/mercado/banco e comparar coordenadas com exo_maps.


## Sétima rodada — novos módulos brasileiros e conferência da base ativa

A árvore atual de `[maps]/exo_maps/meta.xml` foi conferida diretamente no repositório. Ela já carrega, entre outros, prefeitura, banco/ATM, prisão, delegacia/LSPD e interior, FBI, resgate e interior, mecânica, autoescolas, concessionárias, transporte público, empregos, postos, aeroporto, lojas, atrium, cinema, pier e correções do mapa. Isso reforça que a MEKA CITY deve substituir módulos pontuais somente após comparar localização e função; não devemos instalar várias versões do mesmo tipo de prédio.

### Novos candidatos no catálogo brasileiro MTA Resources

- **Mapa MTA:SA — Train Station** — https://www.mtaresources.com.br/resource/216-mapa-mtasa-train-station — estação de trem personalizada para RP; candidato complementar, mas verificar se conflita com estação/infraestrutura já existente.
- **Mapa LS Car Parking** — https://www.mtaresources.com.br/resource/224-mapa-ls-car-parking-mta — estacionamento em Los Santos; a página informa posição aproximada X=1213.71, Y=-1412.42, Z=13.35. Comparar com estacionamentos e mapas já carregados.
- **Mapa MTA:SA — Garagem** — https://www.mtaresources.com.br/resource/217-mapa-mtasa-garagem — garagem personalizada; possível complemento, condicionado a coordenadas e colisões.
- **MAPA ESTACIONAMENTO V2** — https://www.mtaresources.com.br/resource/18-mapa-estacionamento-v2 — outra versão de estacionamento; não escolher junto com LS Car Parking sem comparação.
- **MAPA LOJINHA DE COMIDA V1**, **Mapa McDonald's MTA**, **MAPA POSTO DE GASOLINA V2**, **MAPA LOJINHAS**, **MAPA PRISÃO LV**, **MAPA ARMUNATION** e **PACK DE FAVELAS MTA** aparecem no catálogo de mapas, página 5: https://www.mtaresources.com.br/resources?category=mapas&page=5. O pack de favelas anuncia seis áreas e teleporte; precisa revisar scripts de teleporte e coordenadas, e confirmar se todas as áreas ficam em Los Santos.
- **MAPA BASE DOS BOMBEIROS**, **MAPA DELEGACIA V1/V2**, **MAPA HOSPITAL V1** e **MAPA LOJA DE ROUPAS** aparecem na página 7: https://www.mtaresources.com.br/resources?category=mapas&page=7. A base atual já carrega resource de resgate e delegacia; só considerar substituição após inspeção e comparação.

### Acesso e decisão
As páginas de detalhes do portal continuam condicionando o download à entrada na conta. A descrição pública não permite verificar ZIP, autoria técnica, licença, dependências, scripts, coordenadas ou colisões. Nenhum arquivo foi baixado ou instalado nesta rodada. Não contornar autenticação nem executar scripts de terceiros.

### Próxima ordem de trabalho
1. Continuar usando Los Santos original e preservar `exo_maps`.
2. Priorizar um módulo ainda não coberto ou claramente melhor que o atual: estação/estacionamento/garagem/mercado.
3. Não duplicar hospital, delegacia, bombeiros, mecânica, posto ou prisão sem comparação técnica.
4. Para cada ZIP obtido legitimamente, conferir `meta.xml`, XML de mapa, Lua, TXD/DFF/COL, dependências, coordenadas, `removeWorldModel`, ACL e licença antes de criar um resource separado.

**Status:** pesquisa ampliada; nenhum mapa externo integrado. O workflow de validação da base no commit `68f5fa74ba28d589ec2cfb183fbb5d119617e8b9` concluiu com sucesso.


## Oitava rodada — inventário real dos mapas do repositório

Foi consultada a árvore Git recursiva do projeto e o conteúdo de `[maps]/exo_maps/meta.xml` e `removals.lua`.

### Resultado da árvore
- Foram encontrados **126 arquivos `.map`** dentro de `[maps]/exo_maps`, contando também a pasta `_old_unused`.
- A pasta `_old_unused` contém versões antigas e mapas desativados; sua presença no repositório não significa que estejam carregados.
- O arquivo `meta.xml` é a referência para saber quais mapas são carregados. Não ativar arquivos antigos só porque estão presentes na pasta.

### Cobertura já existente no resource ativo
O `meta.xml` atual já referencia mapas para:
- **Serviços públicos:** prefeitura/câmara, LSPD e interiores, FBI, resgate e interior, prisão.
- **Comércio e serviços:** mecânica, autoescola, concessionárias de carros/motos/barcos, lojas, jardinagem, peixaria, postos e transporte público.
- **Infraestrutura e lazer:** aeroporto (duas versões referenciadas), pier, kartódromo, cinema, atrium, estacionamento subterrâneo, esgoto, estande de tiro e paraquedismo.
- **Atividades e facções:** bancos/ATM, cassino/assaltos, gangues/facções, áreas de gangwar, pesca, logística e empregos.
- **Correções do mundo:** bugfixes, correções de interiores e remoções específicas de objetos originais.

### Risco de sobreposição confirmado
O `removals.lua` ativo contém remoções pontuais de objetos originais em coordenadas de Los Santos, incluindo área do Atrium, uma luminária e outros ajustes. Portanto, qualquer novo pacote que remova prédios ou use `removeWorldModel` deve ser comparado com esse arquivo e com os mapas existentes. Não aplicar remoções genéricas de bairros inteiros.

### Matriz de decisão atualizada
| Área pretendida | Situação no resource ativo | Decisão |
|---|---|---|
| Hospital/resgate | Resgate e interior já carregados; mapas antigos de hospital existem em `_old_unused` | Não instalar outro hospital sem localizar e comparar o atual |
| Delegacia | LSPD, interior e FBI carregados | Não duplicar; só avaliar substituição pontual |
| Mecânica | `unternehmen/mechanic.map` carregado | Não instalar mecânica nova sobre ela |
| Postos | `shop/Tankstellen.map` e `gasstation.map` carregados | Evitar duplicação |
| Concessionária | Três mapas de autohaus/concessionária carregados | Não adicionar outra sem comparar locais |
| Prefeitura | `cityhall.map` e `stadthalle.map` carregados | Manter por enquanto |
| Garagem/estacionamento | `tiefgarage.map` carregado | Estacionamento externo pode ser candidato, após conferir coordenadas |
| Mercado/restaurante | Há lojas e locais comerciais, mas não foi identificado um mercado geral dedicado no `meta.xml` | Candidato mais útil para próximo módulo, se o arquivo puder ser obtido e validado |
| Estação de trem | Não identificada como mapa ativo no `meta.xml` | Candidato possível, ainda sujeito a acesso/licença e coordenadas |

### Próxima ação técnica
A próxima busca deve privilegiar recursos públicos que preencham lacunas reais (mercado/centro comercial/estação) em vez de novas versões de hospital, DP, mecânica ou posto. Cada recurso aprovado ficará em pasta própria e será adicionado ao `meta.xml` apenas após inspeção e teste. Nenhum mapa externo foi instalado nesta rodada.
