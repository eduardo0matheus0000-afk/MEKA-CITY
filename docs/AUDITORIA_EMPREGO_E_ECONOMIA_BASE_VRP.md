# Auditoria técnica — empregos e economia existentes na base MEKA CITY

**Data da auditoria:** 22/12/2026  
**Repositório:** `eduardo0matheus0000-afk/MEKA-CITY`, branch `master`  
**Status:** leitura do código-fonte no GitHub; não houve execução nem teste no servidor local.

## Resultado principal

A base vRP já possui um sistema de empregos integrado. Portanto, a MEKA CITY não deve receber uma segunda agência/economia independente antes de avaliar e adaptar o sistema existente. O caminho correto é personalizar a agência atual e integrar novos trabalhos ao `JobManager` e ao banco oficial.

## Empregos já encontrados

O arquivo `vrp/server/classes/Jobs/JobManager.lua` registra atualmente estes módulos:

- `JobTrashman` — coleta de lixo;
- `JobRoadSweeper` — varredor de ruas;
- `JobLumberjack` — lenhador;
- `JobFarmer` — agricultor;
- `JobPizza` — entregador de pizza;
- `JobHeliTransport` — transporte de helicóptero;
- `JobLogistician` — logística/caminhoneiro;
- `JobForkLift` — empilhadeira;
- `JobTreasureSeeker` — caça ao tesouro;
- `JobGravel` — trabalho de cascalho;
- `JobBoxer` — boxe.

`JobServiceTechnician` aparece comentado no registro do gerenciador e não deve ser considerado ativo.

Há também classes equivalentes na pasta de cliente `vrp/client/classes/Jobs/`, indicando que a implementação de empregos é integrada entre servidor e cliente.

## Economia oficial já existente

- `Player`/`DatabasePlayer` mantêm dinheiro em carteira e conta bancária do personagem.
- `DatabasePlayer:getBankAccount()` e `DatabasePlayer:getBankMoney()` expõem a conta do personagem.
- `DatabasePlayer:transferMoney(...)` e `BankAccount:transferMoney(...)` são os caminhos de transferência financeira já usados pela base.
- `BankServer.get("... ")` fornece contas bancárias institucionais; empregos existentes criam contas próprias, por exemplo `job.trashman`, `job.pizza_delivery` e `job.logistician`.
- Os trabalhos existentes usam `transferMoney` para pagar o personagem e `StatisticsLogger:addJobLog(...)` para registrar estatísticas.
- A tabela de personagem persiste o nível de emprego e o identificador do emprego (`Job`, `JobLevel`).

**Conclusão:** não criar carteira paralela, SQLite de saldo ou pagamentos desconectados. Os novos empregos devem usar o sistema bancário e os registros oficiais da base.

## Controles já existentes

`JobManager` já impede a contratação quando o jogador está em serviço de facção ou empresa, verifica requisitos do emprego, encerra o trabalho anterior ao iniciar outro e limpa o emprego nos hooks de desconexão e morte.

Cada classe de emprego deve continuar responsável pelas validações específicas da sua atividade. A auditoria identificou verificações de veículo, cooldown/tempo e estatísticas em alguns módulos, mas ainda é necessário revisar cada classe individualmente antes de aprovar sua segurança.

## Plano de implementação recomendado

1. Personalizar o catálogo/interface de empregos que já acompanha a base, em vez de criar uma agência concorrente.
2. Preservar `JobManager` como coordenador de contratação e encerramento.
3. Rebalancear os pagamentos nas classes existentes, com valores testados e sem multiplicadores excessivos.
4. Revisar cada evento remoto e cada conclusão de tarefa para garantir que posição, veículo, etapa, dimensão/interior e tempo sejam validados no servidor.
5. Reaproveitar os módulos existentes de lixo, logística e entrega antes de importar scripts externos equivalentes.
6. Só então desenvolver novos módulos de ônibus urbano, guincho e serviços públicos, usando as APIs bancárias e de estatísticas reais.

## Limitações desta auditoria

- Não foi feita execução do resource MTA.
- Não foi feita conexão ao banco de dados real.
- Não foi verificada a instalação local do usuário.
- Não foram aprovados todos os eventos remotos nem todos os valores de pagamento dos empregos.
- O arquivo `JobManager.lua` mostra os empregos registrados, mas a interface visual completa da agência ainda precisa ser revisada.

## Arquivos de referência

- `vrp/server/classes/Jobs/JobManager.lua`
- `vrp/server/classes/Jobs/Job.lua`
- `vrp/server/classes/Jobs/JobTrashman.lua`
- `vrp/server/classes/Jobs/JobPizzaDelivery.lua`
- `vrp/server/classes/Jobs/JobLogistician.lua`
- `vrp/server/classes/Jobs/JobRoadSweeper.lua`
- `vrp/server/classes/Player/Player.lua`
- `vrp/server/classes/Player/DatabasePlayer.lua`
- `vrp/server/classes/Player/Bank/BankAccount.lua`
- `vrp/server/classes/Player/Bank/BankServer.lua`

**Próxima etapa:** revisar a interface atual da agência e os módulos de empregos para definir exatamente o que será personalizado, corrigido ou acrescentado, sem duplicar sistemas.
