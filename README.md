# MEKA CITY — São Paulo Roleplay

**MEKA CITY** é um projeto de servidor Multi Theft Auto: San Andreas (MTA:SA), com proposta **Semi-RP moderno** e uma cidade inspirada em São Paulo.

Este repositório parte do projeto open source **vRoleplay**, mantido originalmente por eXo-OpenSource. A base inclui sistemas de facções, empresas, atividades, casas, apartamentos, garagens, inventário, interface de celular e ferramentas administrativas.

## Identidade do projeto

- **Cidade:** MEKA CITY
- **Ambientação:** São Paulo adaptada
- **Estilo:** Semi-RP moderno
- **Plataforma:** Multi Theft Auto: San Andreas
- **Linguagem principal:** Lua

## Estado atual

Esta é a cópia inicial da base vRoleplay. A identidade e a configuração inicial do servidor estão sendo adaptadas para MEKA CITY. O mapa de São Paulo, os textos em português, as regras, os empregos, as facções e os demais sistemas ainda precisam ser configurados e testados antes da abertura pública.

## Recursos herdados da base

- Facções governamentais, polícia, FBI e exército
- Equipe de resgate e combate a incêndios
- Gangues, máfias e atividades criminosas
- Empresas, autoescola, notícias, mecânica e transporte
- Pesca, cassino, empregos, tuning e minijogos
- Casas, apartamentos, garagens e inventário
- Interface de usuário com celular e aplicativos
- Administração e editor de mapas

## Instalação e operação

A base original recomenda Docker e utiliza MariaDB. Antes de iniciar, configure as variáveis de ambiente obrigatórias descritas no `docker-compose.yml`. Não use senhas padrão em produção.

O servidor público precisa rodar em um computador ou serviço de hospedagem compatível, com portas de rede liberadas. O GitHub Actions serve para automação e builds; **não mantém o servidor MTA online 24 horas**.

## Créditos e licença

Este projeto é derivado de **vRoleplay** (eXo-OpenSource):
https://github.com/eXo-OpenSource/mta-gamemode

A base original é distribuída sob a licença **GNU AGPL v3.0**. Consulte [LICENSE](LICENSE) e mantenha os avisos de copyright e os termos da licença nas redistribuições.

A MEKA CITY é uma adaptação independente e não é afiliada ao projeto original.
