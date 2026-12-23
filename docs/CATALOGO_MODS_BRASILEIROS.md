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
