# Auditoria de catálogo de empregos — MEKA CITY

**Data:** 22/12/2026  
**Escopo:** leitura estática dos JobManager e das classes de emprego no branch `master`. Não representa teste dentro do MTA.

## Resultado confirmado

A base já registra **11 empregos ativos** no mesmo índice do cliente e do servidor. O catálogo futuro deve consumir essa lista existente, sem criar um segundo sistema de contratação.

| Emprego interno | Atividade identificada no código | Pagamento / registro |
|---|---|---|
| `JobTrashman` | Coleta de lixo com veículo de coleta e entrega | Conta institucional `job.trashman`; registra estatística |
| `JobRoadSweeper` | Varrição e recolha de resíduos nas ruas | Conta `job.road_sweeper` |
| `JobLumberjack` | Corte e transporte de árvores em Flatbed | Conta `job.lumberjack`; pagamento por árvores |
| `JobFarmer` | Plantio, colheita e transporte de grãos | Conta `job.farmer`; pagamentos por tarefas |
| `JobPizza` | Entrega de pizzas | Conta `job.pizza_delivery` |
| `JobHeliTransport` | Transporte por helicóptero | Conta `job.heli_transport` |
| `JobLogistician` | Operação logística com caminhões e guindastes | Conta `job.logistician`; valor por transporte |
| `JobForkLift` | Operação de empilhadeira e movimentação de caixas | Conta `job.fork_lift`; pagamento por caixa |
| `JobTreasureSeeker` | Busca e transporte de objetos/tesouros com embarcação | Conta `job.treasure_seeker` |
| `JobGravel` | Pedreira: mineração, carregamento e transporte | Conta `job.gravel` |
| `JobBoxer` | Lutas de boxe com progressão própria | Conta `job.boxer`; progressão de BoxerLevel |

## Regras que precisam ser preservadas

- Cliente e servidor registram os empregos na mesma ordem. Os IDs são derivados dessa ordem; inserir, remover ou reordenar apenas um lado pode associar o ID errado.
- O servidor verifica se o jogador pode trabalhar, se não está em serviço de facção/empresa e chama `checkRequirements` quando o emprego implementa essa validação.
- Vários empregos exigem nível de emprego mínimo; o Boxer verifica progressão própria. Os valores exatos devem ser lidos das constantes de configuração antes de serem exibidos na interface.
- A remuneração é feita por contas institucionais e/ou rotinas específicas de cada emprego. Não criar pagamentos paralelos no catálogo.
- `JobServiceTechnician` está comentado no registro dos dois JobManagers; não deve aparecer como vaga ativa.

## Observações de interface e idioma

- Os títulos e descrições das profissões são entregues às classes pelo sistema de tradução e pelo conteúdo de ajuda/lexicon. A interface individual já está em português, mas isso **não significa** que todas as descrições herdadas estejam traduzidas.
- O cliente inicia com locale `de` e o TranslationManager carrega o pacote `en`; trocar o locale global sem preparar traduções completas pode fazer textos alemães ou ingleses aparecerem misturados.
- A próxima etapa de localização deve criar e carregar um pacote pt-BR coerente, traduzir os textos usados pelos empregos e validar o fallback. Não alterar o locale global antes dessa cobertura.
- A Central de Empregos deve ser uma camada de navegação visual sobre os NPCs/JobManager atuais. Não duplicar blips, NPCs, validação, progressão ou pagamentos.

## Fontes de código auditadas

- `vrp/client/classes/Jobs/JobManager.lua`
- `vrp/server/classes/Jobs/JobManager.lua`
- `vrp/client/classes/Jobs/Job.lua`
- `vrp/server/classes/Jobs/Job.lua`
- Classes de emprego correspondentes em `vrp/client/classes/Jobs/` e `vrp/server/classes/Jobs/`
- `vrp/client/classes/Player/LocalPlayer.lua`
- `vrp/shared/classes/TranslationManager.lua`
- `vrp/files/translation/client.en.po` e `server.en.po`

## Próxima implementação

1. Conferir constantes e requisitos exatos de cada emprego.
2. Preparar traduções pt-BR para os textos usados por essas classes.
3. Só então ativar pt-BR como locale padrão.
4. Construir a tela de catálogo com categorias (Serviços Urbanos, Transporte e Logística, Campo e Produção, Atividades Especiais), chamando o fluxo de contratação existente.
5. Testar contratação, troca de emprego, recusa, desligamento, requisitos e pagamentos no cliente/servidor local.
