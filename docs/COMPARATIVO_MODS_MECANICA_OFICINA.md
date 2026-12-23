# Comparativo de Sistemas de Mecânica — MEKA CITY

**Data da análise:** 22/12/2026  
**Plataforma alvo:** MTA:SA 1.6 + base vRP eXo adaptada  
**Decisão:** nenhum recurso foi instalado ou iniciado no servidor nesta análise.

## Resumo executivo

Não existe um vencedor absoluto entre os dois candidatos inicialmente escolhidos:

- **TioSam Scripts — Sistema de Mecânico:** candidato mais forte para operação/gestão de oficina, estoque de peças e logística de reposição. A documentação exige licença MTAX ativa e lista dependências de inventário, notificação, blur, banco/utilitários. Possui configuração de ACL, idioma pt-BR, markers, rota de reabastecimento, caminhão, quantidade de estoque e objetos de peças.
- **Mechanical System For MTA (AMIRace / GameLight):** a publicação MTA Brasil informa autor, data de 06/09/2022, vídeo introdutório e download via Discord, mas não expõe uma lista técnica verificável de recursos nem o código/arquivo diretamente na página. A avaliação publicada é 5 estrelas/35 avaliações, mas isso não substitui inspeção técnica. Status: não aprovado nem descartado; falta obter os arquivos e inspecionar.

## Terceiro candidato encontrado: Advanced Vehicles System + Vehicle Repair Shop

Repositório público: https://github.com/sairamkishan300/Advanced-Vehicles-System-Vehicle-Repair-Shop-for-Roleplay

O README descreve dois resources MTA:
- `Vehicles`: propriedade e persistência própria de veículos em SQLite, garagem, apreensão, concessionária, painel e documentos.
- `vehiclerepair`: painel HTML para reparos, upgrades, handling, aumento de porta-malas/porta-luvas, cores, faróis e paintjobs; permite pré-visualizar tuning antes de pagar.

O repositório declara licença Apache-2.0 e requisito MTA 1.5.6+. O ZIP `vehiclerepair.zip` está publicado separadamente (cerca de 51 KB), o que facilita uma avaliação isolada. O resource `Vehicles` tem banco próprio e **não deve ser instalado na MEKA CITY**, pois duplicaria propriedade, garagem e persistência que já pertencem à vRP. Mesmo o `vehiclerepair` precisa de revisão de código antes de ser considerado independente: o README menciona integração com dados de storage/veículos do sistema Vehicles e export opcional de inventário `Reswininv`.

Repositório tem pouca adoção pública (2 estrelas no momento da consulta); popularidade não é prova de qualidade. Licença declarada é um ponto positivo, mas ainda é necessário conferir os arquivos e preservar avisos/créditos.

## Comparação prática

| Critério | TioSam Mecânica | Mechanical System AMIRace | Advanced Vehicle Repair |
|---|---|---|---|
| Reparos | Documentação confirma sistema mecânico, peças e estoque; fluxo exato de orçamento deve ser conferido | Não verificável pela página pública | Painel de reparo e preço dinâmico por saúde |
| Modificações/tuning | Não confirmado como tuning completo na documentação consultada | Não verificável | Upgrades, handling, cores e paintjobs |
| Estoque/logística | Estoque, rota, caminhão e reposição documentados | Não verificável | Não é o foco descrito |
| Interface | Configuração visual/markers; avaliar vídeo/arquivos | Vídeo disponível, sem inspeção nesta etapa | Interface HTML com prévia de tuning |
| Licença/custo | Licença MTAX ativa obrigatória; condições comerciais devem ser confirmadas | Download direcionado ao Discord; termos não verificados | Apache-2.0 declarada no GitHub |
| Dependências | Inventário, notificação, blur, banco/utilitários conforme produto | Desconhecidas | MTA; SQLite para resource Vehicles; export Reswininv em parte opcional |
| Adequação à vRP MEKA | Exige adaptação de dependências e economia | Desconhecida até receber os arquivos | Boa referência de UI, mas exige retirar/evitar a camada própria de veículos e revisar integrações |

## O que já existe na MEKA CITY

A auditoria interna em `docs/SISTEMA_MECANICA_OFICINA.md` identificou:
- empresa Mechanic-Tow com eventos de reparo, aceite do motorista, pagamento bancário, comissão e caixa institucional;
- tuning shop com seleção de upgrades, carrinho, cobrança e persistência;
- recursos de guincho/veículos apreendidos;
- item Repair Kit, que não substitui a oficina profissional.

Por isso, a prioridade é integrar e modernizar a experiência, não instalar um segundo sistema de dinheiro/veículos.

## Recomendação

1. **Não comprar nem integrar TioSam ainda.** Primeiro confirmar preço/licença aplicável ao IP do servidor, lista exata de dependências e se há autorização/possibilidade técnica de integração com a vRP existente.
2. **Solicitar/obter o pacote Mechanical System AMIRace** e inspecionar `meta.xml`, scripts server/client, exports, ACL, eventos, banco, dependências e arquivos compilados. A página pública sozinha não permite recomendá-lo como o melhor.
3. **Usar o Advanced Vehicle Repair como candidato de interface e tuning**, começando por revisão isolada do ZIP `vehiclerepair`. Não instalar o resource `Vehicles` nem importar sua base SQLite para a MEKA CITY.
4. Fazer uma oficina única MEKA CITY com recepção, orçamento e aceite, ordens de serviço, reparos, tuning, estoque/peças, funcionários e caixa, preservando os eventos e a persistência vRP.

## Próximos passos técnicos

- Obter e inspecionar os arquivos reais do Mechanical System AMIRace.
- Inspecionar `vehiclerepair.zip` (meta.xml, ACL, eventos, exports, SQL/SQLite e referências a Vehicles/Reswininv).
- Conferir no código da vRP as validações de distância, propriedade, saldo, estado do veículo e comissão.
- Só então escolher componentes para portar e montar um resource de integração próprio.

## Fontes consultadas

- TioSam — documentação do Sistema de Mecânico: https://docs.tiosamscripts.com.br/produtos/mecanica
- TioSam — informações sobre licença MTAX: https://www.tiosamscripts.com.br/servicos
- MTA Brasil — Mechanical System For MTA: https://www.mtabrasil.com.br/2022/09/mechanical-system-for-mta.html
- Advanced Vehicles System & Vehicle Repair Shop: https://github.com/sairamkishan300/Advanced-Vehicles-System-Vehicle-Repair-Shop-for-Roleplay
