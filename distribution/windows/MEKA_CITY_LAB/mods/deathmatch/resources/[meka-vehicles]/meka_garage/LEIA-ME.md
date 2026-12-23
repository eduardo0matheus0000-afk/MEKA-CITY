# MEKA Garage & Dealership — 0.3.0

Resource independente para o laboratorio MEKA CITY. Usa SQLite local (meka_garage.db) e contas MTA autenticadas.

## Instalacao no laboratorio
1. Copie a pasta meka_garage para server/mods/deathmatch/resources/[meka-vehicles]/.
2. No console do servidor, execute refresh.
3. Execute start meka_garage.
4. Confira o log por [MEKA Garage] Banco SQLite pronto.

Nao instalar no servidor principal antes dos testes.

## Identidade visual
- Interface desenhada em DX (DirectX) no cliente, sem bibliotecas externas.
- Tema grafite/preto com vermelho MEKA, tipografia destacada e linhas de selecao.
- Painel central responsivo, ajustado ao tamanho da tela.
- Botoes e listas recebem clique; ESC ou FECHAR fecha a interface.
- Abas de concessionaria e minha garagem compartilham o mesmo visual.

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
- Catalogo usa modelos originais GTA:SA provisórios. Ainda nao sao os carros brasileiros personalizados da MEKA CITY.
- Ainda nao ha financiamento, transferencia entre jogadores, seguro, garagem fisica, persistencia de danos ou salvamento de posicao/combustivel.
- Esta versao ainda nao foi executada no servidor local. Teste interface, resolucoes diferentes, compra, retirada, guarda, acesso a veiculo alheio e reinicio antes de qualquer uso publico.
