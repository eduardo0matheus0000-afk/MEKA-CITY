# Auditoria da interface da Agência de Empregos — MEKA CITY

**Status:** leitura do código no GitHub; nenhuma alteração executável foi aplicada e nenhum teste local foi realizado.

## Interface encontrada

A agência atual não é um catálogo central único. Cada profissão tem seu próprio NPC/ped, blip e descrição, configurados na classe base `vrp/client/classes/Jobs/Job.lua` e nas subclasses.

Ao clicar no NPC, o jogador abre `JobGUI`, definido em `vrp/client/classes/GUIForms/Job/JobGUI.lua`.

A janela atual tem 600×460 pixels, imagem de cabeçalho, texto descritivo e três botões: aceitar, recusar/sair e informações. O texto padrão e os rótulos estão em alemão, e a imagem inicial é `files/images/Jobs/HeaderTrashman.png`.

## Fluxo de contratação atual

1. O NPC de uma profissão recebe o clique.
2. `Job:onPedClick()` prepara descrição, imagem e callbacks no `JobGUI`.
3. O botão aceitar envia `jobAccepted` com o ID da profissão.
4. O servidor verifica serviço em facção/empresa e requisitos do emprego.
5. O servidor atribui o emprego ao personagem e o cliente inicia a classe correspondente.
6. O botão recusar/sair envia o evento para encerrar o emprego atual, se corresponder.

O `JobManager` no cliente e no servidor mantém a mesma ordem de profissões para que os IDs correspondam. Essa ordem precisa ser preservada ou substituída por identificadores estáveis antes de adicionar ou reordenar empregos.

## Decisão de design para MEKA CITY

Recomenda-se manter os NPCs e as rotinas específicas de cada emprego, mas modernizar a apresentação em duas etapas:

### Etapa A — personalização segura
- Traduzir todos os textos visíveis da agência para português brasileiro.
- Substituir imagem, título, descrição e instruções por identidade visual MEKA CITY.
- Ajustar botões para `CONTRATAR`, `SAIR DO EMPREGO` e `DETALHES`.
- Mostrar categoria, requisitos, veículo e faixa de pagamento apenas quando os dados reais da profissão estiverem disponíveis.
- Não inventar salários na interface; primeiro auditar a fórmula de pagamento de cada módulo.

### Etapa B — catálogo central
- Criar uma recepção/central de empregos com categorias: Serviços Urbanos, Transporte, Logística, Construção e Outros.
- Exibir as profissões disponíveis em lista e abrir detalhes antes da contratação.
- Continuar chamando o `JobManager` e as classes de trabalho existentes.
- Evitar duplicar NPCs, blips ou pagamentos quando uma profissão já possui ponto próprio.
- Garantir que o catálogo obtenha a lista do servidor e que o servidor continue validando contratação e requisitos.

## Pontos técnicos que precisam de cuidado

- A lista `m_Jobs` aparece tanto no cliente quanto no servidor; IDs dependem da ordem idêntica nos dois lados.
- `JobManager:Event_jobAccepted` é o ponto do servidor que valida e inicia a contratação.
- `JobGUI` é uma janela GUI customizada do framework, não uma página HTML; qualquer redesenho deve usar os componentes existentes do framework ou adicionar arquivos corretamente ao `meta.xml`.
- A interface atual fecha após aceitar/recusar/informar; manter comportamento previsível e bloquear cliques duplicados.
- A interface não deve decidir pagamento nem nível: esses dados devem vir do servidor.

## Próxima alteração sugerida

Começar pela tradução e identidade visual da janela atual `JobGUI`, sem mexer nos módulos de pagamento. Em seguida, revisar os valores e requisitos reais de cada emprego. Depois disso, desenhar o catálogo central como uma camada de navegação para os empregos existentes.

## Arquivos examinados

- `vrp/client/classes/GUIForms/Job/JobGUI.lua`
- `vrp/client/classes/Jobs/Job.lua`
- `vrp/client/classes/Jobs/JobManager.lua`
- `vrp/server/classes/Jobs/JobManager.lua`
- `vrp/server/classes/Jobs/Job.lua`
- `vrp/meta.xml`

**Limite da auditoria:** código-fonte consultado no GitHub; sem execução do MTA, sem screenshots do jogo e sem teste da interface no cliente.
