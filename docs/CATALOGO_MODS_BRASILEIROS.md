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
- A documentação exige **MTA 1.6 Nightly (recomenda a versão mais recente)**, cliente atualizado e conhecimento básico de Lua/modelos. O servidor MEKA local foi confirmado anteriormente como MTA 1.6, mas ainda não foi confirmado como Nightly. Portanto, **não instalar na instância atual** até confirmar a build e testar numa cópia isolada.
- O sistema faz os clientes baixarem os arquivos de modelos ao entrar; considerar tamanho total do pack e impacto no tempo de conexão.
- A migração de versões antigas pode exigir mudanças em scripts que usam element data; não misturar versões nem migrar diretamente o `vrp`.

**Resultado:** recurso promissor para suportar futuros veículos/skins exclusivos, mas não é um pack de carros pronto. Fica aprovado apenas para avaliação em laboratório depois de confirmar a versão Nightly e revisar a documentação completa. Nenhum arquivo foi instalado no servidor MEKA.
