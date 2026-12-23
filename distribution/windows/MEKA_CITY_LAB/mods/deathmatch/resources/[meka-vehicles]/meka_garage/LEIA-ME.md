# MEKA Garage & Dealership — 0.2.0

Resource independente para o laboratorio MEKA CITY. Usa SQLite local (meka_garage.db) e contas MTA autenticadas.

## Instalacao no laboratorio
1. Copie a pasta meka_garage para server/mods/deathmatch/resources/[meka-vehicles]/.
2. No console do servidor, execute refresh.
3. Execute start meka_garage.
4. Confira o log por [MEKA Garage] Banco SQLite pronto.

Nao instalar no servidor principal antes dos testes.

## Configurar o ponto fisico da concessionaria
1. Entre no servidor com uma conta que esteja no grupo ACL Admin.
2. Va ate o local escolhido no mapa, no chao e na dimensao/interior corretos.
3. Execute /meka_setloja uma vez. O ponto fica salvo no SQLite e reaparece apos reiniciar o resource.
4. Os jogadores usam o marcador vermelho para abrir o catalogo.

## Interface
- Ao entrar no marcador, abre a tela da concessionaria.
- A aba MINHA GARAGEM mostra os veiculos da conta autenticada, com ID, modelo e estado GUARDADO/FORA.
- RETIRAR cria o veiculo selecionado perto do jogador e impede uma segunda retirada do mesmo ID.
- GUARDAR exige que o jogador esteja como motorista do veiculo MEKA correspondente. O servidor valida dono, ID e veiculo atual antes de recolher.
- ATUALIZAR recarrega a lista. VOLTAR retorna ao catalogo (somente dentro do marcador).
- O comando /minhagaragem abre a tela da garagem em qualquer local. Para guardar pela interface, abra a tela enquanto estiver no veiculo como motorista.
- O comando /guardarcarro continua disponivel como alternativa.

## Comandos
- /meka_setloja — define a posicao atual como concessionaria (somente Admin).
- /minhagaragem — abre a interface da garagem do jogador.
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
- Os veiculos ativos sao controlados em memoria. Em reinicio do resource/servidor, veiculos em uso podem ser recolhidos pelo ciclo de vida do resource e voltam a aparecer como guardados.
- Catalogo usa modelos originais GTA:SA provisórios. Ainda nao sao os carros brasileiros personalizados da MEKA CITY.
- Ainda nao ha financiamento, transferencia entre jogadores, seguro, garagem fisica, persistencia de danos ou salvamento de posicao/combustivel.
- Este resource ainda nao foi executado no servidor local. Teste com duas contas, incluindo compra, retirada, guarda, tentativa de acessar carro alheio e reinicio, antes de qualquer uso publico.
