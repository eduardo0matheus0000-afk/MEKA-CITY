# MEKA CITY — Coleta de mods públicos (rodada 07)

Data: 22/12/2026  
Alvo: MTA:SA 1.6, RP urbano brasileiro. Foco em coleta de lixo, SAMU e caminhões de serviço.

## Candidatos

| Categoria | Conteúdo | Fonte | Triagem |
|---|---|---|---|
| Trabalho urbano | Trabalho de lixeiro + caminhão, publicado como resource MTA, autor indicado Kraus MTA | https://www.mtabrasil.com.br/2018/06/trab-de-lixeiro-caminhao-kraus-mta.html | Candidato prioritário para inspeção por ser apresentado como trabalho MTA. Confirmar dependências, IDs, scripts e estado do download. |
| Trabalho urbano | Trabalho limpador de entulhos: recolher entulho e carregar em trailer, recompensa configurável; publicação diz estar descompilado e pensado para RP | https://www.mtabrasil.com.br/2019/06/trabalho-limpador-de-entulhos.html | Candidato interessante para atividade econômica; conferir mapa incluso, rotas, pontos e compatibilidade com economia MEKA. |
| Emergência | Sistema SAMU completo: base, skin, ambulância e helicóptero; pacote anunciado com 14 MB | https://www.mtabrasil.com.br/2020/07/sistema-de-samu-totalmente-completo.html | Pacote amplo, mas revisar scripts e ACL com cuidado. Não conceder privilégios Admin a resources desconhecidos. |
| Emergência | Sistema SAMU + aplicativo de chamadas; comandos /192 e /cancelar, ACL própria SAMU | https://www.mtabrasil.com.br/2021/10/sistema-samu-aplicativo.html | Pode inspirar/fornecer fluxo de despacho. A página informa senha para o arquivo; só considerar se o pacote puder ser obtido legitimamente e inspecionado. |
| Emergência | Ambulância SAMU, ID 416; créditos indicam modelo InquisidorMODS, edições Vermilion093 e RetrKill0, giroflex Junior_Djjr e pinturas _•Mazen•_ | https://www.mtabrasil.com.br/2019/12/ambulancia-samu.html | Candidato de veículo, mas a própria publicação recebeu reclamações sobre créditos. Preservar cadeia completa de autoria e confirmar permissões. |
| Caminhão de lixo | Trashmaster modificado; DFF/TXD pequenos, autor do modelo informado minde95s | https://www.mixmods.com.br/forum/f20-veiculos/t3345-trashmaster-caminhao-de-lixo-gta-sa | É mod de veículo GTA SA, não resource MTA completo. Pode ser avaliado como modelo substituto somente após conferir autorização e arquivos. |
| Caminhão de lixo | FAP Trashmaster; descrição do arquivo lista linerun.dff e linerun.txd e afirma funcionar em MTA/SAMP | https://pt.libertycity.net/files/gta-san-andreas/111346-fap-lixo-master.html | Candidato de veículo mais promissor para teste técnico, mas é substituição de modelo e usa ID 403/Linerunner conforme arquivo; confirmar ID exato, autoria e colisão antes de testar. |
| Caminhão de lixo | Garbage Truck Driver (Gari), script CLEO para GTA SA single-player | https://www.gtainside.com/sanandreas/mods/201682-garbage-truck-driver-gari/ | Não instalar no servidor MTA: é CLEO. Usar apenas como referência conceitual para um trabalho de gari nativo em Lua. |

## Decisões para MEKA CITY

1. Priorizar inspeção do resource MTA de lixeiro + caminhão e do trabalho de entulhos; são mais diretamente úteis ao RP.
2. Avaliar o sistema SAMU como conjunto separado: despacho, atendimento, base, veículos e ACL própria. Nunca conceder Admin geral por conveniência.
3. Separar modelos de veículos de scripts de trabalho. Um DFF/TXD não implementa por si só a profissão, rotas, pagamento ou garagem.
4. CLEO/ASI de single-player não entra no servidor MTA. Reimplementar em Lua qualquer mecânica desejada.
5. Nenhum arquivo desta rodada foi baixado, extraído, executado, testado ou instalado. Os links são referências públicas para triagem; não comprovam compatibilidade nem licença de redistribuição.

## Próxima etapa

Obter os arquivos dos dois trabalhos urbanos e do pacote SAMU, inspecionar ZIP/RAR de forma segura e listar recursos, dependências, IDs e permissões ACL antes de copiar qualquer coisa para a distribuição MEKA.
