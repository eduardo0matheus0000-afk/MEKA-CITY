# MEKA CITY — coleta de mods, rodada 03

Data: 22/12/2026  
Status: pesquisa técnica; nenhum modelo novo foi baixado ou instalado nesta rodada.

## Resultado da busca em repositórios GitHub

A busca por repositórios públicos com veículos brasileiros MTA/GTA SA não retornou um pacote de veículos que pudesse ser identificado e validado como frota brasileira pronta para uso. A busca por arquivos DFF/TXD encontrou principalmente código de recursos, não modelos de carros distribuíveis. Portanto, não cadastrar esses resultados como veículos disponíveis.

## Ferramenta de instalação avaliada

### Deltanic/ModLoader
- Repositório: https://github.com/Deltanic/ModLoader
- README consultado: https://github.com/Deltanic/ModLoader/blob/master/README.md
- Função: carrega modificações DFF/TXD organizadas em pastas de veículos; aceita arquivos de handling em formato HND.
- Requisito documentado pelo projeto: conceder ao resource acesso a restartResource via ACL.
- Decisão MEKA: candidato para laboratório, não instalar no servidor público ainda. Antes, revisar o código Lua, testar em cópia isolada e avaliar o privilégio ACL solicitado. Não conceder ACL Admin nem permissões amplas por conveniência.

## Novos candidatos de veículos encontrados

| Modelo | Fonte | Estado |
|---|---|---|
| Saveiro G7 | https://www.mtabrasil.com.br/2018/08/saveiro-g7.html | Link MediaFire listado pela publicação; arquivo ainda não obtido |
| Saveiro Cross Fixa (ID 543) | https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-cross-fixa.html | Link MediaFire listado; arquivo ainda não obtido |
| Saveiro GL | https://www.mtabrasil.com.br/2017/03/mod-carro-saveiro-gl.html | Página aponta para Cabine Mods MTA; arquivo ainda não obtido |

## Procedimento quando o arquivo estiver acessível

1. Baixar o ZIP/RAR da fonte pública.
2. Inspecionar a lista de arquivos e tamanhos sem executar nada.
3. Procurar DFF, TXD, COL, handling e instruções de instalação.
4. Verificar se o pacote exige scripts, plugins ou permissões adicionais.
5. Registrar créditos e origem.
6. Instalar primeiro em ambiente MEKA_CITY_LAB, nunca direto no servidor principal.
7. Testar spawn, textura, colisão, handling, streaming e download do cliente.
8. Só então marcar como aprovado para produção.

## Limitações desta rodada

- Nenhum ZIP foi baixado nesta sessão.
- Nenhum DFF/TXD foi adicionado ao repositório.
- Nenhum veículo foi testado no MTA 1.6.
- Links externos de hospedagem podem bloquear automação; isso não comprova que o arquivo esteja indisponível para download manual.

## Próxima prioridade

Obter primeiro o arquivo da Saveiro G7 ou Saveiro Cross, e depois os modelos das viaturas Hilux/PMESP já catalogados nas rodadas anteriores. Não substituir modelos originais do GTA nem alterar IDs sem conferir conflitos com o catálogo de veículos e os resources existentes.
