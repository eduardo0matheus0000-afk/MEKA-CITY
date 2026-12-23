# MEKA CITY — Coleta de mods públicos (rodada 09)

Data: 22/12/2026  
Alvo: MTA:SA 1.6. Foco em centralizar empregos e evitar recursos desconectados.

## Candidato principal

| Recurso | Fonte | Conteúdo anunciado | Situação |
|---|---|---|---|
| Sistema de Agência de Empregos | https://www.mtaresources.com.br/resource/287-sistema-de-agencia-de-empregos | Publicado em 05/10/2026. Painel de contratação/demissão, blip, marcador, notificações e mapa interativo. Empregos: Lixeiro, Delivery, Carregador, Sedex, Minerador, Pedreiro, Caminhoneiro, Montador, Hotdog e Aposentado. Arquivos listados: meta.xml, Config.lua, server.lua, main.lua, util.lua e assets. Compatibilidade anunciada: MTA:SA 1.5.8+. | Página consultada; o download exige entrar com Discord. Não foi possível obter os arquivos para inspeção. A compatibilidade declarada é do autor, ainda não testada no MTA 1.6 da MEKA. |

## Referências técnicas adicionais

- Lista comunitária de recursos MTA recomendados, com foco em código Lua aberto e não ofuscado: https://forum.multitheftauto.com/topic/146791-recommended-mtasa-resources/ . Usar como índice de descoberta, não como garantia automática de qualidade/licença.
- Repositório oficial de recursos padrão do MTA, licença MIT salvo indicação específica: https://github.com/multitheftauto/mtasa-resources . Serve para conferir exemplos e recursos base do servidor.
- Framework vRoleplay eXo-OpenSource, licença AGPL-3.0, com transporte público, mecânica/guincho, resgate e empregos: https://github.com/eXo-OpenSource/mta-gamemode . Já documentado como base ampla; não copiar módulos isolados sem dependências e obrigações da licença.

## Plano de integração MEKA

1. Não instalar a agência sem baixar e revisar todos os arquivos, especialmente Config.lua, server.lua e meta.xml.
2. Conferir se os empregos chamam recursos externos, exports, ACL, banco de dados ou tabelas próprias.
3. Adaptar os nomes, pontos, blips, salários e requisitos para a economia MEKA CITY.
4. Integrar primeiro em laboratório, não no servidor principal; testar contratar, trocar, pedir demissão, reconectar e morrer/respawnar.
5. Garantir que o sistema de emprego não duplique pagamento com trabalhos já existentes.
6. Nenhum arquivo foi baixado, extraído, executado, testado ou instalado nesta rodada. A página exige autenticação Discord para entrar no fluxo de download.

## Decisão

A agência de empregos passa a ser o candidato prioritário para centralizar os trabalhos da cidade, mas fica bloqueada até obter o pacote por meio do fluxo legítimo do site e fazer auditoria técnica. Não contornar autenticação nem presumir que o número de downloads comprova segurança.
