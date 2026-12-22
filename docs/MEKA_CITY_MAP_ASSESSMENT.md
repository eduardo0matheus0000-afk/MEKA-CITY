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
