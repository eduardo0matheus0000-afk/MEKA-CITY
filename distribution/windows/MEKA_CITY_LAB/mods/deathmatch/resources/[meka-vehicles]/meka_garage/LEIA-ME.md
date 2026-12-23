# MEKA Garage & Dealership — 0.1.0

Resource independente para o laboratorio MEKA CITY. Usa SQLite local (meka_garage.db) e contas MTA autenticadas.

## Instalacao no laboratorio
1. Copie a pasta meka_garage para server/mods/deathmatch/resources/[meka-vehicles]/.
2. No console do servidor, execute refresh.
3. Execute start meka_garage.
4. Confira o log por [MEKA Garage] Banco SQLite pronto.

Nao instalar no servidor principal antes dos testes.

## Configurar o ponto físico da concessionária
1. Entre no servidor com uma conta que esteja no grupo ACL `Admin`.
2. Vá até o local escolhido no mapa, no chão e na dimensão/interior corretos.
3. Execute `/meka_setloja` uma vez. O ponto fica salvo no SQLite e reaparece após reiniciar o resource.
4. Os jogadores usam o marcador vermelho para abrir o catálogo e iniciar o test-drive.

## Interface
Ao entrar no marcador da concessionaria, a janela MEKA abre automaticamente. Selecione um veiculo e use COMPRAR ou TEST-DRIVE. O cursor aparece enquanto a janela estiver aberta.

## Comandos
- `/meka_setloja` — define a posição atual como concessionária (somente Admin).
- `/testdrive ID` — test-drive de 60 segundos dentro da concessionária.
- /catalogo — lista veiculos e precos.
- /comprarcarro ID — compra e registra o veiculo na conta logada.
- /garagem — lista veiculos pertencentes a conta.
- /retirarcarro ID — cria o veiculo perto do jogador.
- /guardarcarro — guarda o veiculo retirado pelo resource.
- /vendercarro ID — vende por 50% do preco cadastrado.

## Importante
- A interface visual usa a GUI nativa do MTA (nao precisa baixar bibliotecas extras). O catalogo usa modelos originais do GTA:SA apenas como veiculos provisórios de teste. Ainda nao sao os carros brasileiros personalizados da MEKA CITY.
- O ponto de compra/retirada ainda nao tem coordenadas fixas; este MVP permite comprar e retirar em qualquer local do laboratorio. Isso precisa ser restringido a concessionaria antes da abertura publica.
- Persistencia por nome de conta MTA; jogador precisa estar autenticado.
- O banco e criado automaticamente na pasta do resource.
- Dinheiro, propriedade e IDs sao verificados no servidor. Nenhum dado de compra e aceito do cliente.
- A venda remove o registro da conta e paga metade do preco original.
- Nao existe ainda financiamento, transferencia entre jogadores, test-drive, seguro, garagem fisica ou persistencia de danos.
- Este resource nao foi executado no servidor local; e uma primeira implementacao para teste controlado. Revise logs e teste com duas contas antes de qualquer uso publico.
