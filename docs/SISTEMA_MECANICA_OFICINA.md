# Sistema de Mecânica e Oficina — MEKA CITY

**Decisão de produto:** o emprego de mecânico será tratado dentro de um sistema próprio de oficina. Ele não será uma vaga comum da Central de Empregos. A oficina terá duas frentes principais: **reparos** e **modificações/tuning**.

## Escopo aprovado

### 1. Atendimento e reparos
- Recepção de veículos danificados.
- Diagnóstico/avaliação e orçamento antes de iniciar o serviço.
- Reparos feitos por mecânicos em serviço, com confirmação do proprietário.
- Cobrança ao cliente e remuneração do mecânico/caixa da oficina.
- Histórico básico do serviço e do veículo.
- Futuramente: atendimento de emergência e guincho como serviço relacionado, sem misturar automaticamente com reparo de oficina.

### 2. Modificações e personalização
- Tuning visual e funcional já suportado pela base: upgrades GTA, rodas, cores, neon, faróis, variantes e recursos adicionais existentes.
- Orçamento e confirmação antes da compra.
- Restringir alterações a veículos que o jogador pode modificar.
- Salvar as alterações nos veículos persistentes.
- Futuramente: catálogo de peças brasileiras e upgrades customizados, depois de verificar os assets e compatibilidade.

### 3. Operação da oficina
- Oficina física com recepção/atendimento e área de serviço.
- Mecânicos com entrada/saída de serviço e permissões próprias.
- Painel de ordens de serviço: aguardando, em atendimento, aguardando aprovação, concluído/cancelado.
- Caixa da oficina e remuneração configurável.
- Interface em português e identidade visual MEKA CITY.
- A oficina deve atender jogadores e seus veículos; regras para veículos de facção/empresa/grupo serão preservadas e respeitarão permissões existentes.

## O que já existe na base (auditoria estática)

1. **Empresa Mechanic-Tow:** `vrp/server/classes/Business/Companies/Mechanic-Tow.lua` já possui eventos de reparo com aprovação do motorista, cálculo de preço a partir da saúde do veículo, pagamento bancário, comissão ao mecânico e caixa institucional. Também tem recursos de guincho/veículos apreendidos e serviços relacionados.
2. **Cliente MechanicTow:** `vrp/client/classes/Business/Companies/MechanicTow.lua` já cria NPCs e interface de retirada de veículos, além de lógica de mangueira/abastecimento.
3. **Oficina de tuning:** `vrp/server/classes/Vehicles/VehicleTuningShop.lua` e `vrp/client/classes/GUIForms/Vehicle/VehicleTuningGUI.lua` já implementam entrada na garagem, seleção de upgrades, carrinho, cálculo/cobrança e salvamento.
4. **Persistência de tuning:** `vrp/server/classes/Vehicles/Extensions/VehicleTuning.lua` e as classes relacionadas mantêm personalizações.
5. **Kit de reparo:** existe `ItemRepairKit.lua`, mas é um item de emergência simples; não substitui o atendimento profissional da oficina.

## Diretriz de arquitetura

- Não criar outro emprego de mecânico isolado nem duplicar o sistema de reparo e o tuning.
- Reaproveitar e integrar os sistemas existentes numa experiência única de oficina.
- Manter o fluxo seguro no servidor: validar propriedade/permissão, estado do veículo, distância/local da oficina, mecânico em serviço, orçamento e saldo antes de executar e cobrar.
- Toda ação que altera veículo ou dinheiro deve ser validada no servidor; o cliente apenas apresenta a interface e envia solicitações.
- Manter os sistemas antigos funcionando enquanto a integração é desenvolvida em etapas pequenas.
- Não alterar o índice dos empregos nos JobManagers sem atualizar os dois lados e revisar persistência/IDs.

## Relação com a Central de Empregos

- A vaga de mecânico não será exibida como emprego genérico na Central.
- A profissão será vinculada à empresa/oficina e ao respectivo sistema de serviço.
- `JobServiceTechnician` permanece desativado até a decisão de integração. Não reativar agora: primeiro mapear se suas rotinas antigas podem ser aproveitadas sem conflito.
- A Central de Empregos pode ter um atalho informativo para a oficina, mas contratação, escala e pagamentos ficam no módulo próprio da mecânica.

## Etapas de implementação

1. Mapear o registro da empresa, permissões, NPCs, markers e coordenadas atuais da oficina.
2. Auditar todos os eventos de reparo e tuning, especialmente validação de origem, propriedade, distância e cobranças.
3. Desenhar uma interface única MEKA CITY com opções **Reparos**, **Modificações**, **Ordens de Serviço** e **Entrar/Sair de Serviço** (as opções aparecem conforme cargo/permissão).
4. Integrar o reparo com orçamento e aceite do cliente, preservando as validações e a comissão.
5. Integrar tuning no fluxo da oficina sem duplicar o carrinho, compra e persistência existentes.
6. Testar em ambiente local: cliente sem dinheiro, veículo sem dano, veículo de terceiro, mecânico fora de serviço, recusa do orçamento, cancelamento, compra de tuning, reconexão e persistência.
7. Só depois considerar novos serviços (pintura avançada, funilaria, troca de pneus, guincho, upgrades customizados e peças brasileiras).

## Estado

**Planejamento e auditoria estática.** Nenhuma alteração de lógica de reparo/tuning foi feita nesta etapa; é necessário validar os sistemas dentro do MTA antes de publicar como funcional.
