# MEKA CITY — Plano de adaptação

## Objetivo

Transformar a cópia da base vRoleplay em um servidor MTA:SA de **Semi-RP moderno**, ambientado em uma versão adaptada de São Paulo.

## Princípios

- Manter os créditos e cumprir a licença AGPL-3.0 da base original.
- Não publicar credenciais, chaves de API ou senhas no repositório.
- Não ativar sistemas que ainda não tenham sido configurados e testados.
- Priorizar estabilidade, desempenho e regras claras antes de aumentar a capacidade de jogadores.
- Separar conteúdo original da base e conteúdo criado especificamente para MEKA CITY.

## Etapas

### 1. Preparação técnica
- [x] Criar fork da base vRoleplay.
- [x] Identificar a estrutura de build e dependências principais.
- [x] Alterar o nome público inicial para MEKA CITY.
- [x] Remover e-mail e senha herdados da configuração do servidor.
- [x] Trocar os valores padrão inseguros do Docker por variáveis obrigatórias.
- [x] Remover o endereço padrão do fórum da configuração de exemplo.
- [x] Criar workflow automático de validação Lua e compilação da base.
- [ ] Executar build completo e corrigir erros encontrados.
- [ ] Validar a inicialização do MTA e a conexão com MariaDB.

### 2. Identidade e idioma
- [ ] Revisar textos visíveis ao jogador e traduzir para português brasileiro.
- [ ] Criar regras e mensagens oficiais do servidor.
- [ ] Definir nomes, descrições e hierarquias das organizações.
- [ ] Substituir marcas e links do servidor original quando aparecerem na interface.

### 3. Mapa e ambientação
- [x] Inventariar os mapas herdados e identificar dependências iniciais (ver `docs/MEKA_CITY_MAP_ASSESSMENT.md`).
- [ ] Definir bairros e zonas de São Paulo adaptada.
- [ ] Planejar spawn inicial, prefeitura, hospital, delegacia, mecânicas, lojas e empregos.
- [ ] Criar/instalar mapa compatível com GTA:SA e testar colisões, streaming e desempenho.
- [ ] Não remover o mapa original até o mapa substituto estar validado.

### 4. Sistemas Semi-RP
- [ ] Revisar empregos legais e economia.
- [ ] Revisar polícia, resgate, mecânica e organizações criminosas.
- [ ] Definir progressão, salários, preços e punições.
- [ ] Testar inventário, veículos, casas, garagens e salvamento de dados.
- [ ] Revisar permissões administrativas e proteção contra abuso.

### 5. Testes e lançamento
- [ ] Testar com poucos jogadores antes de ampliar os slots.
- [ ] Testar reconexão, reinício, persistência do banco e logs.
- [ ] Fazer backup e validar restauração.
- [ ] Configurar hospedagem, firewall e portas públicas.
- [ ] Abrir beta fechado antes do lançamento público.

## Mapa inicial proposto

A cidade será dividida em zonas inspiradas na Região Metropolitana de São Paulo. Os nomes abaixo são uma proposta de organização, não representam ainda áreas construídas no mapa:

- **Centro:** prefeitura, comércio, bancos, empregos e serviços públicos.
- **Zona Norte:** bairros residenciais, oficinas e áreas industriais.
- **Zona Sul:** áreas residenciais, comércio local e serviços.
- **Zona Leste:** bairros populares, terminais e áreas de expansão.
- **Zona Oeste:** áreas comerciais, condomínios e serviços.
- **Rodovias e periferia:** ligações entre zonas, postos, pedágios e áreas rurais.

A implementação física dessas zonas depende da escolha e validação de um mapa GTA:SA adequado. Este documento não declara que o mapa de São Paulo já esteja instalado.

## Execução e hospedagem

GitHub Actions pode automatizar lint, compilação e publicação de imagens. Não é hospedagem persistente: o servidor de jogo precisa rodar em um computador ligado ou em um host compatível com MTA e MariaDB.
