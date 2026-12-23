# Implementação — Agência de Empregos MEKA CITY (etapa 01)

**Status:** alterações de interface gravadas na branch `master`; aguardam teste dentro do cliente MTA.

## Arquivos alterados

- `vrp/client/classes/GUIForms/JobGUI.lua`
- `vrp/client/classes/Jobs/Job.lua`

## O que mudou

- Janela agora tem título `MEKA CITY | CENTRAL DE EMPREGOS` e botão nativo de fechar.
- Textos da janela e botões passaram para português brasileiro: `CONTRATAR`, `DETALHES`, `SAIR / CANCELAR`.
- Adicionada área de título da profissão; `Job:onPedClick()` agora envia o nome da vaga para a interface.
- Descrição e imagem continuam sendo fornecidas pela classe específica de cada emprego.
- Balão do NPC passou para português: `Emprego: ...` e `Clique para conhecer esta profissão!`.
- Mantidos os callbacks/eventos existentes de aceitar, recusar e consultar informações. Não foram alterados os pagamentos nem as regras de contratação.

## Limitações e validação pendente

- Não foi possível executar o cliente MTA nesta etapa.
- A janela ainda usa a imagem de cabeçalho fornecida por cada emprego; a arte de marca MEKA CITY ainda não foi criada.
- Nomes e descrições das profissões continuam vindo do sistema de tradução/lexicon existente; a tradução completa desses textos precisa ser revisada em etapa própria.
- A tela ainda é a janela individual de cada NPC, não o catálogo central de categorias.
- Conferir no jogo alinhamento, fontes, cores, botão de fechar, contratação, detalhes e cancelamento antes de avançar para mudanças maiores.

## Próxima etapa

Revisar os textos traduzidos de cada profissão e conferir a tela no cliente. Depois, desenhar o catálogo central como camada de navegação sobre o `JobManager` existente, sem duplicar a contratação ou os pagamentos.
