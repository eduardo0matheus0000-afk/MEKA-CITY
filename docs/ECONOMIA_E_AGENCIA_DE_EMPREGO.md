# Economia e Agência de Empregos — MEKA CITY

**Status:** especificação de implementação; ainda não é um resource instalado ou testado.  
**Plataforma-alvo:** MTA:SA 1.6, Lua, base vRP integrada do repositório.

## 1. Objetivo

Criar uma Agência de Empregos como ponto central de contratação. O jogador consulta as profissões disponíveis, escolhe uma, recebe objetivos no mapa, executa o serviço e recebe pagamento pela economia oficial do personagem.

A agência não deve criar uma segunda carteira, outro sistema de banco ou um sistema paralelo de experiência. Deve integrar-se aos serviços já existentes na base vRP após inspeção das APIs reais.

## 2. Fonte única de dinheiro

- A carteira/banco do personagem na base vRP é a única fonte de verdade.
- Cada pagamento deve passar por uma função de serviço do servidor, nunca por evento confiado ao cliente.
- O cliente pode solicitar início/fim de tarefa, mas o servidor valida personagem, emprego ativo, veículo, distância, etapa, tempo mínimo e recompensa.
- Não criar saldo local em SQLite ou em tabela própria de empregos.
- Se a base possuir histórico de transações, registrar o pagamento nela. Caso não possua, planejar integração após identificar a API, sem inventar nomes de funções.

## 3. Fluxo do jogador

1. O jogador chega ao balcão da Agência de Empregos.
2. A interface mostra nome, descrição, requisitos, faixa de pagamento e nível necessário.
3. O jogador aceita uma profissão; apenas uma atividade remunerada pode ficar ativa por vez.
4. O servidor cria uma sessão de trabalho e define a rota/objetivo.
5. Cada etapa é validada no servidor.
6. Ao concluir, o servidor calcula e credita a recompensa.
7. A sessão é encerrada; o jogador pode voltar à agência para trocar de profissão.

A desconexão, morte, troca indevida de dimensão/interior ou abandono do veículo de serviço devem encerrar ou suspender a sessão de forma segura, conforme regra específica do emprego.

## 4. Tabela inicial de remuneração

Valores de balanceamento propostos para teste fechado, não valores finais:

| Profissão | Pagamento por serviço completo | Dificuldade |
|---|---:|---|
| Entregador | R$ 120–220 | Fácil |
| Coletor de lixo | R$ 180–260 | Fácil/média |
| Limpador de entulho | R$ 200–320 | Média |
| Motorista de ônibus | R$ 180–300 | Média |
| Caminhoneiro | R$ 250–450 | Média/alta |
| Guincheiro | R$ 220–380 | Média/alta |
| Motorista de serviço | R$ 160–280 | Fácil/média |

### Regras de equilíbrio

- Pagar por rota/serviço validado, não por clique ou por segundo parado.
- A rota mais longa ou difícil pode pagar mais, mas o ganho por minuto deve permanecer próximo entre empregos.
- Recompensas exibidas antes do aceite devem ser faixas reais; o valor final deve ser calculado no servidor.
- Sem bônus multiplicadores permanentes no lançamento.
- Bônus temporários, se adicionados depois, devem ter limite e registro.
- Ajustar valores com dados de tempo médio e dinheiro gerado por hora em testes com jogadores.

## 5. Progressão sem inflação

Progressão é reputação/experiência de profissão, não dinheiro gratuito.

- Nível 1: acesso aos serviços básicos.
- Nível 2: liberado após 10 serviços válidos.
- Nível 3: liberado após 30 serviços válidos.
- Níveis maiores podem liberar rotas, veículos e contratos especiais, sem multiplicadores altos de pagamento.
- Progresso só é concedido após conclusão validada.
- Evitar recompensar repetição instantânea da mesma rota; usar variação de destinos e cooldown curto.

## 6. Regras de segurança anti-exploit

- Todas as recompensas e mudanças de estado são calculadas no servidor.
- Validar distância do marcador/entrega e sequência correta das etapas.
- Validar veículo de serviço e jogador motorista quando aplicável.
- Impedir duas sessões simultâneas e pagamentos duplicados.
- Gerar identificador único por serviço concluído.
- Aplicar cooldown após conclusão e limite de sessões por janela de tempo.
- Cancelar sessão se o jogador tentar concluir etapas fora de ordem.
- Não conceder pagamento se o resource reiniciar no meio da tarefa; restaurar sessão apenas se houver persistência segura e validação completa.
- Registrar início, conclusão, cancelamento, valor pago e motivo de rejeição em log sem dados secretos.

## 7. Organização de resources proposta

~~~text
[meka-jobs]/
  meka_job_agency/
    meta.xml
    config.lua
    server/
      main.lua
      sessions.lua
      validation.lua
      rewards.lua
    client/
      agency.lua
      routes.lua
    shared/
      jobs.lua
~~~

Esta é uma estrutura planejada. Antes de criar os arquivos executáveis, inspecionar a base vRP para descobrir as funções reais de dinheiro, identidade, personagem, permissões, blips, markers e notificações. Não presumir APIs.

## 8. Integração dos empregos existentes

A Agência será o catálogo/contratante central. Cada emprego será um módulo de atividade que entrega resultados ao serviço central de pagamento:

- Entregador: rotas de encomendas.
- Coletor de lixo: coleta em pontos e descarte no destino.
- Limpador de entulho: coleta de materiais e entrega.
- Motorista de ônibus: linha com paradas e passageiros simulados, se suportado.
- Caminhoneiro: retirada e entrega de carga.
- Guincheiro: chamado, engate e entrega de veículo.
- Motorista de serviço: rotas de utilidade pública.

Não importar vários sistemas de emprego completos sem antes remover ou desativar seus pagamentos próprios. Reaproveitar apenas módulos cuja licença, dependências, código e compatibilidade sejam verificáveis.

## 9. Critérios de aceite

- Um personagem não consegue manter dois empregos remunerados ativos ao mesmo tempo.
- O jogador não consegue escolher o valor do pagamento pelo cliente.
- Repetir o evento de conclusão não duplica o pagamento.
- Distância, rota, veículo e sequência são verificados pelo servidor.
- O dinheiro aparece na carteira/banco oficial da base.
- Trocar de emprego encerra a sessão anterior.
- Desconectar não concede pagamento.
- Todos os valores e requisitos podem ser ajustados em configuração.
- Testes em cópia local antes de ativar no servidor principal.

## 10. Próxima etapa técnica

Inspecionar a implementação real da base vRP e localizar:
1. API de identidade/personagem;
2. API de carteira e banco;
3. sistema de notificações e interface;
4. criação de markers, blips e checkpoints;
5. jobs existentes e eventuais pagamentos duplicados.

Somente depois dessa inspeção criar o resource executável e ligar cada profissão à API real. Até lá, esta especificação não deve ser tratada como sistema instalado.
