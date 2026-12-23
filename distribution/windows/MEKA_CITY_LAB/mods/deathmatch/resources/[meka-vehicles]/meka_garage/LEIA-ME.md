# MEKA Garage & Dealership — 0.4.0

Resource independente para o laboratorio MEKA CITY. Usa SQLite local (meka_garage.db) e contas MTA autenticadas.

## Instalacao no laboratorio
1. Copie a pasta meka_garage para server/mods/deathmatch/resources/[meka-vehicles]/.
2. No console do servidor, execute refresh.
3. Execute start meka_garage.
4. Confira o log por [MEKA Garage] Banco SQLite pronto.

Nao instalar no servidor principal antes dos testes.

## Identidade visual e previa dos veiculos
- Interface DX grafite/preta com identidade vermelha MEKA.
- Na concessionaria, a lista fica ao lado de um painel de previa; selecione um modelo para ver nome, ID do modelo e preco.
- A previa atual e uma ilustracao vetorial 2D desenhada em tempo real por DirectX, sem arquivos externos ou dependencias.
- Importante: essa arte e ilustrativa, nao e uma foto nem uma renderizacao fiel do modelo original GTA. Os modelos GTA:SA do catalogo continuam provisórios.
- Painel responsivo, selecao por clique, rolagem da lista e fechamento com ESC.

## Configurar o ponto fisico da concessionaria
1. Entre no servidor com uma conta que esteja no grupo ACL Admin.
2. Va ate o local escolhido no mapa, no chao e na dimensao/interior corretos.
3. Execute /meka_setloja uma vez. O ponto fica salvo no SQLite e reaparece apos reiniciar o resource.
4. Os jogadores usam o marcador vermelho para abrir o catalogo.

## Interface e comandos
- Entrar no marcador abre a concessionaria.
- MINHA GARAGEM mostra os veiculos da conta autenticada, com ID, modelo e estado GUARDADO/FORA.
- RETIRAR cria o veiculo selecionado perto do jogador; o servidor impede retirada duplicada.
- GUARDAR exige que o jogador seja motorista do veiculo MEKA correspondente; propriedade e ID sao conferidos no servidor.
- ATUALIZAR recarrega a lista. VOLTAR retorna ao catalogo somente dentro do marcador.
- /minhagaragem abre a garagem em qualquer local.
- /meka_setloja — define a posicao atual como concessionaria (somente Admin).
- /testdrive ID — test-drive de 60 segundos dentro da concessionaria.
- /catalogo — lista veiculos e precos.
- /comprarcarro ID — compra e registra o veiculo na conta logada.
- /garagem — lista veiculos pertencentes a conta.
- /retirarcarro ID — cria o veiculo perto do jogador.
- /guardarcarro — guarda o veiculo retirado pelo resource.
- /vendercarro ID — vende por 50% do preco cadastrado.

## Seguranca e limites atuais
- Persistencia por nome de conta MTA; jogador precisa estar autenticado.
- Banco criado automaticamente na pasta do resource.
- Dinheiro, propriedade, IDs e operacoes de retirada/armazenamento sao validados no servidor. O cliente apenas solicita a acao.
- A venda remove o registro da conta e paga metade do preco original.
- Veiculos ativos sao controlados em memoria. Em reinicio do resource/servidor, veiculos em uso podem ser recolhidos e voltam a aparecer como guardados.
- Ainda nao ha financiamento, transferencia entre jogadores, seguro, garagem fisica, persistencia de danos ou salvamento de posicao/combustivel.
- Esta versao ainda nao foi executada no servidor local. Teste o painel em resolucoes diferentes, clique/rolagem, compra, retirada, guarda, acesso a veiculo alheio e reinicio antes de qualquer uso publico.


## Frota brasileira
O catálogo ainda contém veículos originais provisórios do GTA:SA. A triagem de modelos brasileiros, critérios de licença, créditos e integração está em [docs/VEICULOS_BRASILEIROS_MEKA.md](https://github.com/eduardo0matheus0000-afk/MEKA-CITY/blob/master/docs/VEICULOS_BRASILEIROS_MEKA.md). Nenhum mod brasileiro foi incluído até agora; a prévia DX atual é uma ilustração genérica.
