# Catálogo de mods brasileiros — MEKA CITY

Atualizado em 22/12/2026. Esta lista é uma triagem inicial, não uma declaração de que os arquivos foram baixados, testados ou aprovados para produção.

## Critérios de entrada

1. Confirmar autoria/créditos e autorização de uso e redistribuição.
2. Inspecionar ZIP/RAR, arquivos executáveis, scripts Lua, `meta.xml`, dependências e ACL.
3. Testar em cópia isolada do MTA 1.6 antes de levar ao servidor principal.
4. Conferir IDs de modelos, colisões, dimensões, interiores, LODs e impacto de desempenho.
5. Não conceder ACL de Admin a recursos de terceiros. Nunca executar EXE/DLL desconhecido.

## Candidatos encontrados

| Categoria | Candidato | Origem e informações verificadas | Situação |
|---|---|---|---|
| Viaturas | S10 PRF, Spin PMESP, Voyage GCM, Ranger PMERJ | [Publicação MTA Brasil](https://www.mtabrasil.com.br/2020/08/mtasa-pack-de-viaturas-leves.html). A publicação identifica os modelos e informa conversão por Daddy Mapper; comentários mencionam créditos CentralMods/RetrKill0. ZIP listado: [mtasa_pack_de_viaturas_leves.zip](https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mtasa_pack_de_viaturas_leves.zip). | Candidato prioritário; ainda não baixado/inspecionado. Obter autorização/créditos dos autores originais antes de redistribuir. |
| Skins | Pack de 26 skins brasileiras | [Publicação MTA Brasil](https://www.mtabrasil.com.br/2018/03/pack-skins-brasileiras-mta.html). Atribuído a Meneses; descrição cita 26 skins e arquivo skins.xml com IDs. Download encaminha para MJ Mods. | Em análise; download externo e autoria/licença de cada skin precisam ser conferidos. |
| Mapa | Mapa Favela — DaddyMapper | [Publicação MTA Brasil](https://www.mtabrasil.com.br/2021/01/mtasa-mapa-favela.html), com vídeo e autor identificados. ZIP listado: [mtasa_mapa_favela.zip](https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mtasa_mapa_favela.zip). | Candidato para teste em dimensão isolada; ainda não baixado/inspecionado. |
| Mapa + scripts | Favela completa, duas skins e scripts BaseFAC/PortaoFAC | [Publicação MTA Brasil](https://www.mtabrasil.com.br/2021/07/favela-completa-168-kb-skins-scripts.html). Requer senha obtida na descrição de vídeo e a publicação avisa que cilindros ficam invisíveis. | Não aprovado para integração: senha/instalação pouco transparente e scripts ACL precisam auditoria. |
| Veículos | Pack de 17 carros | [Publicação MTA Brasil](https://www.mtabrasil.com.br/2020/06/mtasa-pack-de-carros.html). 152 MB, IDs descritos como incluídos no script; substitui no cliente. | Não prioritário; antigo e exige conferir IDs, origem e instalação client-side. |

## Decisão para a MEKA CITY

- Priorizar primeiro assets estáticos: viaturas, skins e mapas.
- Não importar scripts de facção/inventário/prisão sem revisão linha a linha e teste de ACL.
- Não colocar esses conteúdos diretamente no `vrp` nem substituir arquivos do servidor em funcionamento.
- Preparar cada candidato em pasta de staging, mantendo créditos, URL de origem, hash SHA-256, lista de arquivos e resultado do teste.
- A arquitetura `vrp` continua dependente de MariaDB/configuração; este catálogo não transforma o repositório em uma instalação pronta.

## Limitação desta rodada

Os links diretos dos ZIPs foram identificados nas páginas, mas o ambiente de trabalho não conseguiu estabelecer conexão para baixar os arquivos. Portanto, nenhum ZIP foi incorporado ao repositório ou declarado seguro/testado nesta etapa.
 

## Novos achados — segunda triagem (22/12/2026)

### Veículos recentes
- [Pack de carros e motos com placas brasileiras](https://www.mtaresources.com.br/resource/99-pack-de-carros-e-mots-mta-sa): página indica publicação em 09/07/2026, mas exige autenticação para acessar ações e não expõe autoria, licença ou arquivos. **Não aprovado.**
- [Toyota Hilux Polícia](https://www.mtaresources.com.br/resource/202-toyota-hilux-policia-para-mta): página indica 26/07/2026, mas exige login com Discord; autoria/licença e conteúdo não estão visíveis. **Não aprovado.**

A lista do portal também mostra Nivus, Ranger, BMW GS, Blazer e SW4 policiais. Textos promocionais e contagem de downloads não comprovam qualidade técnica nem autorização de redistribuição.

### Sistemas e bibliotecas com código público
- [mradar](https://github.com/rifleh700/mradar): repositório público para radar/HUD refeito para MTA:SA, licença MIT, atualizado em 03/09/2026. **Candidato para laboratório**; revisar meta.xml, dependências e conflito com HUD da base.
- [Add Models](https://github.com/Fernando-A-Rocha/mta-add-models): recurso para adicionar modelos ao MTA, licença GPL-3.0, atualizado em 10/12/2026. **Candidato técnico prioritário** para teste isolado de modelos customizados.
- [DGS](https://github.com/thisdp/dgs): biblioteca DX GUI; README declara DGS Public License (DPL v1) e proíbe republicar edições. **Não copiar para pacote distribuído** sem autorização compatível.
- [Lockpicking Mechanic](https://github.com/httpRick/lockpick): README descreve mecânica Lua client-side e modelos originais; licença explícita não localizada nesta triagem. **Em espera** até confirmar licença e revisar meta.xml/código.

A lista comunitária do fórum MTA relaciona recursos de proximidade, lockpick, HUD, DGS, radar e novos modelos. A planilha indica atualização em 19/11/2025; é ponto de partida, não certificação.

## Próxima ordem de trabalho
1. Testar `mta-add-models` em cópia limpa e isolada do MTA 1.6.
2. Auditar `mradar` e verificar conflito com o HUD da base `vrp`.
3. Retomar assets brasileiros quando arquivos e licenças estiverem acessíveis.
4. Não adicionar ao servidor ativo até teste local e registro de créditos/licenças.


## Auditoria técnica detalhada — Newmodels v6 Red

Repositório: [Fernando-A-Rocha/mta-add-models](https://github.com/Fernando-A-Rocha/mta-add-models).

- README identifica o projeto como **Newmodels v6 Red**, que adiciona skins, veículos e objetos por alocação client-side de modelos.
- Licença declarada: **GPL-3.0**. Distribuição/modificação deve respeitar os termos da GPL e manter avisos/código-fonte aplicáveis.
- A árvore do repositório contém documentação, migração, exemplos de veículos e objetos e um resource `newmodels_red`.
- O `meta.xml` da tag v6.0.1 declara `min_mta_version` `1.6.0-9.22649.0` para cliente e servidor. O log do servidor MEKA mostrou `1.6.0-9.24109.0` como `minclientversion`, mas isso ainda não confirma a versão exata do servidor nem substitui o teste isolado. O script de preparação do laboratório foi criado, porém ainda não foi executado no PC.
- O sistema faz os clientes baixarem os arquivos de modelos ao entrar; considerar tamanho total do pack e impacto no tempo de conexão.
- A migração de versões antigas pode exigir mudanças em scripts que usam element data; não misturar versões nem migrar diretamente o `vrp`.

**Resultado:** recurso promissor para suportar futuros veículos/skins exclusivos, mas não é um pack de carros pronto. Fica aprovado apenas para avaliação em laboratório depois de confirmar a versão Nightly e revisar a documentação completa. Nenhum arquivo foi instalado no servidor MEKA.


## Segunda triagem de mapas brasileiros — 22/12/2026

Os itens abaixo foram encontrados em publicações da comunidade MTA Brasil. São **candidatos para inspeção**, não downloads aprovados:

| Candidato | Informações da publicação | Decisão inicial |
|---|---|---|
| [Favela pra Roleplay — MTA Brasil](https://www.mtabrasil.com.br/2022/02/favela-pra-roleplay.html) | Publicação de 27/02/2022 descreve favelinha detalhada, base privada e spawns de skins/veículo; IDs citados: skins 140/141 e veículo 560 (Sultan). | Melhor candidato para inspeção visual inicial; precisa obter arquivos, conferir autoria/licença, coordenadas, colisões e scripts. |
| [Favela da MLC — TM STORE](https://www.mtabrasil.com.br/2021/04/favela-da-mlc-tm-store.html) | Autor indicado: leTomyYyx; mapa para favela/base, com contato da comunidade. | Candidato de mapa; confirmar autorização e compatibilidade antes de baixar/integrar. |
| [Favela grande — JeFF Mapper](https://www.mtabrasil.com.br/2020/08/mta-favela-by-jeff-mapper.html) | Autor identificado como JeFF Mapper; descrito como mapa grande. | Candidato secundário; conferir escala e posição no mapa de San Andreas para evitar sobreposição. |
| [Favela completa com skins, veículos e scripts](https://www.mtabrasil.com.br/2021/05/favela-completa-212-kb-skins-veiculos.html) | A publicação lista 3 skins, 2 carros, scripts BaseNew/PortaoNew e proteção ACL; avisa que cilindros ficam invisíveis e que senha está em vídeo. | Não aprovar pacote inteiro. Se houver interesse, separar apenas o mapa depois de inspecionar; scripts e modelos ficam bloqueados até auditoria. |
| [Favela CJ super leve](https://www.mtabrasil.com.br/2023/02/favela-cj-super-leve.html) | Publicação de 16/02/2023 descreve mapa low-poly na Grove, spawn, portão e ACL FXR. | Candidato leve para teste, mas ACL/script precisa ser revisado e autorização confirmada. |

**Prioridade de pesquisa:** inspecionar primeiro o mapa de Favela pra Roleplay e a Favela da MLC, mantendo cada mapa em dimensão/área de teste. Não combinar vários mapas antes de conferir coordenadas e colisões. A página de publicação não comprova licença de redistribuição; manter créditos e pedir autorização ao autor quando necessário.


## Ferramentas de distribuição de modelos — 22/12/2026

### Mod Downloader
- Repositório: [Fernando-A-Rocha/mta-mod-downloader](https://github.com/Fernando-A-Rocha/mta-mod-downloader).
- Licença declarada no GitHub: **GPL-3.0**.
- O README descreve um painel CEGUI para o jogador ativar/desativar mods de substituição (skins, veículos, objetos/armas), permissões por mod e opção alternativa de interface DGS.
- O resource administra a lista de arquivos em `meta.xml`; os arquivos de modelos precisam estar no servidor. O README também inclui exemplos de mods de terceiros, que não devem ser redistribuídos sem verificar os créditos/licenças próprios.
- **Situação:** candidato para laboratório, não instalado. Testar primeiro com a interface CEGUI padrão, sem DGS; revisar `meta.xml`, permissões e scripts de armazenamento antes de iniciar. Não conectar ao `vrp` até confirmar compatibilidade e experiência do jogador.

### Referência oficial de resources MTA
- [multitheftauto/mtasa-resources](https://github.com/multitheftauto/mtasa-resources) mantém a coleção de resources que acompanha o MTA; o repositório declara licença MIT, salvo indicação diferente por recurso.
- Usar como referência para comparar resources padrão e dependências, não como substituto automático dos resources específicos do gamemode MEKA.
- A documentação do MTA define resource como uma pasta ou ZIP com `meta.xml`; cada resource deve ser inspecionado e iniciado separadamente.

### Lista comunitária de código aberto
- [awesome-mta-sa](https://github.com/AlexRazor1337/awesome-mta-sa) reúne recursos, bibliotecas, gamemodes e mapas gratuitos/de código aberto. É um índice de descoberta, não certificação: conferir a licença do repositório original e as dependências de cada projeto antes de usar.


### Modloader Reborn — auditoria técnica (22/12/2026)

- Repositório: [Fernando-A-Rocha/mta-modloader-reborn](https://github.com/Fernando-A-Rocha/mta-modloader-reborn).
- Última release identificada: **v1.2.2**, publicada em 18/09/2024; não é correto chamá-la de lançamento recente em 2026.
- Licença declarada: **GPL-3.0**.
- O `meta.xml` da versão v1.2.2 exige MTA mínimo `1.6.0-9.22505.0` para cliente e servidor.
- Suporta substituição automática de modelos de veículos, skins e objetos por nome ou ID. Procura DFF/TXD/COL dentro da pasta `mods`, inclusive subpastas; não possui painel para o jogador escolher individualmente.
- O `meta.xml` solicita `general.ModifyOtherObjects`. No código analisado, a permissão é consultada ao verificar arquivos externos pertencentes a outros resources. O teste inicial deve manter os modelos dentro da própria pasta do resource e não conceder essa ACL nem Admin.
- O código carrega os modelos em lotes no cliente, com configurações de quantidade por lote e intervalo. Testar o tempo de carregamento e desempenho com poucos modelos antes de ampliar.
- Preparador isolado criado em `tools/prepare-meka-modloader-reborn.ps1`; fixa a tag v1.2.2, confere versão e requisito mínimo, calcula SHA-256 e não sobrescreve destino existente.
- Manual de teste: `docs/TESTE_LAB_MODELOS_HUD.md`.

**Decisão:** aprovado apenas para preparação e teste em laboratório. Não foi baixado nem instalado pelo assistente no PC do usuário e não foi iniciado no servidor. Não rodar junto com Newmodels v6 Red até separar os IDs e testar colisões/conflitos.


## Triagem de veículos brasileiros — 22/12/2026

| Candidato | Evidência pública | Avaliação para MEKA CITY |
|---|---|---|
| [Pack de viaturas leves — MTA Brasil](https://www.mtabrasil.com.br/2020/08/mtasa-pack-de-viaturas-leves.html) | A publicação lista S10 PRF, Spin PMESP, Voyage GCM e Ranger PMERJ; o publicador declara que apenas converteu os modelos. | Boa seleção temática e tamanhos individuais informados como leves, mas autoria dos modelos originais precisa ser rastreada. **Não redistribuir nem integrar antes de confirmar créditos e autorização.** |
| [Pack PMESP v1 Low Poly — Davi](https://www.mtabrasil.com.br/2020/09/pack-pmesp-v1-low-poly-leve-by-davi.html) | Chevrolet Spin, Chevrolet Blazer e uma skin; anunciado como low-poly/leve. | Candidato para laboratório depois de verificar origem dos modelos, IDs e licença. |
| [Pack PMESP v2 Low Poly — Davi](https://www.mtabrasil.com.br/2020/09/pack-pmesp-v2-low-poly-leve-by-davi.html) | Spacefox, Chevrolet S10 e uma skin. | Candidato para laboratório; mesmos requisitos de autoria/licença e auditoria técnica. |
| [Pack de motos — Sr.Deluxe](https://www.mtabrasil.com.br/2020/06/mtasa-pack-de-moto.html) | Três motos, 25 MB, substituição no cliente; IDs indicados no script. | Candidato secundário; conferir IDs, arquivos e créditos antes de uso. |
| [Jetta sem placa leve](https://www.mtabrasil.com.br/2022/03/jetta-sem-placa-leve-mta-sa.html) | Publicação descreve customização de rodas e vidros, tamanho aproximado de 9 MB no MTA. | Candidato civil; conferir se é resource MTA ou substituição client-side e validar direitos do modelo. |
| [Pack carros e motos com placas brasileiras — MTA Resources 1.6](https://www.mtaresources.com.br/resource/99-pack-de-carros-e-mots-mta-sa) | Página informa publicação em 09/07/2026 e anuncia veículos com placas brasileiras. Download exige autenticação; não exibe autoria/licença/arquivos nesta consulta. | Mais atual na descrição, mas **bloqueado** até identificar autores, termos de uso, formato e conteúdo do pacote. |
| [Chevrolet S10 PMESP — LibertyCity](https://libertycity.net/files/gta-san-andreas/243853-chevrolet-s10-pmesp.html) | Página lista upload em 30/09/2026 e vários créditos de autores/modelos. É um mod de GTA San Andreas, não um resource MTA validado. | Referência visual para procurar autorização e versão MTA; não instalar diretamente no servidor. |
| [Vídeo PMESP — Gustavo Gomes](https://www.youtube.com/watch?v=46vLadJ-e2o) | Publicado em 02/01/2026; descrição lista créditos de diversos autores de viaturas e skins. | Fonte para rastrear autores e pedir autorização; não é um pacote validado para redistribuição. |

### Seleção inicial e regras de aprovação

1. Priorizar para avaliação os packs PMESP low-poly do Davi e o pack de viaturas leves, pois descrevem modelos específicos e foco em baixo peso.
2. Para veículos civis, procurar modelos individuais com autor e licença claros antes de adotar packs grandes.
3. O pack de motos é candidato, mas só após mapear os IDs e confirmar que não substitui veículos que o gamemode já utiliza.
4. Não considerar contagem de downloads, título "HD", visualização de página ou data recente como prova de qualidade, segurança ou licença.
5. Cada veículo deverá ser inspecionado em DFF/TXD/COL, tamanho, colisão, handling, iluminação, portas/peças, LOD, ID/modelo e dependências. Testar um por vez em servidor de laboratório.
6. Nenhum desses arquivos foi baixado, validado ou incorporado nesta triagem. Publicações que apenas convertem ou republicam modelos não comprovam direito de redistribuição.


## Frota de emergência e serviços públicos — 22/12/2026

| Categoria | Candidato encontrado | Créditos / riscos | Decisão |
|---|---|---|---|
| SAMU | [Ambulância SAMU — MTA Brasil](https://www.mtabrasil.com.br/2019/12/ambulancia-samu.html) | A publicação lista modelo InquisidorMODS, edições Vermilion093 e RetrKill0, giroflex Junior_Djjr e pintura _Mazen_. Há comentários questionando créditos. | Não aprovar até confirmar autorização com os titulares e conferir o arquivo original. |
| SAMU | [Helicóptero SAMU 2019](https://www.mtabrasil.com.br/2019/10/helicoptero-da-samu-2019.html) | Autor indicado: TopZera; usa Police Maverick, ID 497. | Candidato visual; verificar modelo, licença e compatibilidade. |
| SAMU | [Sistema SAMU + gerenciamento de chamadas](https://www.mtabrasil.com.br/2021/10/sistema-samu-gerenciamento-de-chamadas.html) | Autor indicado: LG7; comando /192. | Avaliar código isolado; não substituir saúde/hospital do gamemode sem integração. |
| SAMU | [Sistema SAMU + aplicativo](https://www.mtabrasil.com.br/2021/10/sistema-samu-aplicativo.html) | Usa /192 e /cancelar; ACL Samu; arquivo com senha externa. | Bloqueado até obter código-fonte e verificar dependências/licença. |
| Bombeiros | [Viatura Bombeiro](https://www.mtabrasil.com.br/2020/04/viatura-bombeiro.html) e [Caminhão Bombeiro](https://www.mtabrasil.com.br/2020/04/caminhao-bombeiro.html) | Publicações sem ficha técnica/licença clara dos modelos. | Referências para pesquisa, não aprovadas para integração. |
| Emergência | [Giroflex Real 2.0](https://www.mtabrasil.com.br/2021/10/sistema-giroflex-real-20-mtasa.html) | Autor indicado: LG7; comandos J/K. | Candidato de laboratório; conferir binds e conflito com controles da base. |

### Estrutura de garagem definida

A frota será separada por função, mantendo cada resource independente e com meta.xml próprio:

- [meka-vehicles]/policia/ — PMESP, PRF, GCM e Polícia Civil.
- [meka-vehicles]/civis/ — compactos, sedãs, SUVs, picapes e utilitários.
- [meka-vehicles]/motos/ — motos civis e de serviço.
- [meka-vehicles]/emergencia/ — ambulâncias, viaturas médicas e helicópteros autorizados.
- [meka-vehicles]/bombeiros/ — caminhões e veículos de resgate.
- [meka-vehicles]/servicos/ — coleta, manutenção, transporte e veículos de trabalho.

Essa é a organização-alvo; as pastas só recebem recursos depois da validação. Não mover resources existentes do vrp nem renomear dependências sem revisar os includes.

### Regras extras para sistemas de emergência

- Sistemas antigos de SAMU podem alterar vida, morte, hospital, ACL e comandos de cura; não iniciar junto com o vrp sem revisar conflitos.
- Nunca conceder Admin ou resource.* amplo para fazer um pacote funcionar. Criar ACL mínima somente após revisar o código e as permissões necessárias.
- Conflito de autoria, arquivo protegido/compilado sem fonte ou senha de download sem licença verificável significa manter o item bloqueado.
- Nenhum veículo ou sistema de emergência listado foi baixado, instalado ou testado no servidor MEKA nesta triagem.


## Frota civil nacional — triagem complementar (22/12/2026)

| Candidato | Evidência encontrada | Decisão para MEKA CITY |
|---|---|---|
| [Saveiro GL](https://www.mtabrasil.com.br/2017/03/mod-carro-saveiro-gl.html) | Publicação MTA Brasil informa 1,56 MB e que o autor original consta nas configurações do mod; origem apontada para Cabine Mods MTA. | **Primeiro candidato civil leve** para inspeção. Antes de integrar, confirmar o nome do autor nos arquivos, licença/permissão e formato de instalação. |
| [Pack leve de carros brasileiros](https://www.mtabrasil.com.br/2017/10/pack-de-carros-leve-mta.html) | Lista Gol G3/G5/GTI, Kadett, Palio Weekend, Parati, Saveiro G3/G5, Uno e Voyage; 88 MB. Link de origem direciona a MJ Mods. | Candidato interessante pelo conjunto nacional, mas autoria/licença e IDs precisam ser verificados item por item; não importar o pack inteiro ainda. |
| [Saveiro Cross com pancadão](https://www.mtabrasil.com.br/2016/10/mta-sa-volkswagen-saveiro-cross-com.html) | Créditos indicam Vinny3D e conversão por [F]ernandes. | Candidato secundário; confirmar licença do modelo e recursos de som antes de teste. |
| [Pack Volkswagen — 19 carros](https://www.mtabrasil.com.br/2020/05/mtasa-pack-de-carros-volkswagen-sem-lag.html) | Publicação informa 167 MB, autor desconhecido e modelos com low-poly removido. | **Reprovado nesta etapa**: peso elevado e autoria não identificada. |
| [Pack de 17 carros — Sr.Deluxe](https://www.mtabrasil.com.br/2020/06/mtasa-pack-de-carros.html) | 152 MB, substituição client-side, IDs listados em script; autor do pack indicado, mas autores dos modelos não detalhados. | Não integrar como pacote fechado; só considerar veículos individuais após conferir créditos e arquivos. |
| [GTA Brasil — conversão total](https://github.com/pedrolecio/gta-brasil) | Repositório público declara GPL-3.0 e possui arquivo de créditos. Inclui veículos brasileiros, mas é uma conversão para GTA San Andreas, não resource MTA pronto. | **Fonte de referência/conversão**, não instalar diretamente. Conferir créditos por modelo e adaptar/testar cada veículo em resource MTA separado, respeitando GPL-3.0. |
| [MixMods — carros brasileiros stock](https://www.mixmods.com.br/gta-sa/carros-brasileiros-stock/) | Índice editorial de modelos nacionais, com créditos e requisitos variáveis; alguns usam sistemas como VehFuncs/ImVehFt. | Usar para descobrir modelos e autores. Não presumir compatibilidade MTA nem redistribuição autorizada. |

### Decisão de frota civil inicial

- Prioridade de inspeção: Saveiro GL leve; depois selecionar individualmente Gol, Uno, Palio, Corsa/Kadett e picape/utilitário de fontes com autoria identificável.
- Evitar packs grandes sem autoria clara e modelos com dependências de GTA modificado que não existam no MTA.
- O GTA Brasil GPL-3.0 é uma fonte promissora para pesquisa e conversão, mas cada modelo precisa ter créditos próprios conferidos e ser empacotado como resource MTA com meta.xml, arquivos DFF/TXD/COL e handling apenas quando aplicável.
- Não substituir veículos do mapa inteiro de uma vez. Primeiro testar um veículo em ID reservado/ambiente de laboratório, depois validar colisão, handling, textura, LOD, consumo de memória e sincronização entre dois clientes.
- Nenhum arquivo desta lista foi baixado, convertido ou instalado no servidor MEKA nesta triagem.


## Verificação adicional de Saveiros e fonte GPL — 22/12/2026

- [Saveiro GL — MTA Brasil](https://www.mtabrasil.com.br/2017/03/mod-carro-saveiro-gl.html): a publicação informa 1,56 MB e diz que o autor original aparece nas configurações do mod; encaminha para Cabine Mods MTA. **Mantida como primeiro candidato leve**, mas o arquivo ainda precisa ser obtido e inspecionado para confirmar autor, licença, arquivos DFF/TXD/COL, ID e eventuais scripts.
- [Saveiro Surf fixa + som — MTA Brasil](https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-surf-fixasom-by-homer.html): a publicação atribui a edição a +Homer/GRAVE BRASIL MUSIC, informa ID 605 e declara que o servidor pode aplicar sua logo desde que mantenha os créditos. Isso é uma permissão descrita pelo publicador para aquela edição, mas não comprova por si só os direitos sobre todos os modelos/sons de terceiros. **Não aprovada para redistribuição até conferir o pacote e os créditos originais.**
- [Saveiro G2 — MTA Brasil](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g2.html) e [Saveiro G4 com som](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g4-com-som.html): as páginas identificam o autor como desconhecido. **Não priorizar** enquanto não houver autoria/licença verificável.
- [GTA Brasil — repositório e créditos](https://github.com/pedrolecio/gta-brasil): o README declara GPL-3.0 e o arquivo de créditos lista muitos autores de modelos e veículos. A licença do projeto não substitui a checagem dos créditos e condições de cada asset de terceiros. O conteúdo é uma conversão total para GTA San Andreas, não um resource MTA pronto; o manual de instalação também pressupõe um GTA SA modificado. **Usar apenas como fonte de pesquisa/conversão controlada, não copiar a instalação completa para o servidor MTA.**

### Próximo passo técnico
A Saveiro GL continua sendo a primeira candidata para inspeção, mas não será criado um resource falso com arquivos de modelo ausentes. Quando o ZIP original estiver disponível, verificar conteúdo, origem, créditos, licença, ID e dependências; só então montar a pasta independente com meta.xml em MEKA_CITY_LAB. Nenhum desses veículos foi baixado ou instalado nesta etapa.
