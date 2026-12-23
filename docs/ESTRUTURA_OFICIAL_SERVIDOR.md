# Estrutura oficial de distribuição — MEKA CITY

Este documento define como a MEKA CITY será organizada para instalação em um servidor MTA:SA no Windows.

## Regra principal

O repositório de desenvolvimento NÃO deve ser copiado inteiro para dentro de `server/mods/deathmatch/resources`. A base vRoleplay em `vrp/` é um gamemode integrado, com dependências e banco de dados próprios. Ela permanece no local original até existir um pacote de instalação testado.

## Estrutura do servidor instalado

```text
MEKA_CITY_SERVER/
├── server.exe                         # fornecido pela instalação oficial do MTA Server
├── mods/
│   └── deathmatch/
│       ├── acl.xml                    # permissões do servidor
│       ├── mtaserver.conf             # configuração do servidor
│       ├── resources/
│       │   ├── [meka-core]/           # recursos essenciais MEKA
│       │   ├── [meka-ui]/             # interfaces e HUD
│       │   ├── [meka-character]/      # login e criação de personagem
│       │   ├── [meka-world]/          # mapas e mundo
│       │   ├── [meka-jobs]/           # empregos e economia
│       │   ├── [meka-factions]/       # polícia, hospital e facções
│       │   ├── [meka-vehicles]/       # veículos, garagens e concessionária
│       │   ├── [meka-housing]/        # casas e empresas
│       │   ├── [meka-items]/          # inventário e celular
│       │   └── [meka-admin]/          # administração
│       └── database/                  # somente dados/configuração local, se exigido
├── database/
│   ├── schema/                        # SQL versionado
│   └── backups/                       # backups locais; nunca publicar dados reais
├── config/
│   ├── server/                        # modelos de configuração
│   └── secrets/                       # segredos locais, fora do Git
├── logs/
├── backups/
└── LEIA-ME-INSTALACAO.txt
```

## Estrutura de desenvolvimento neste repositório

- `vrp/`: gamemode original integrado. Não dividir seus arquivos em resources independentes sem mapear dependências.
- `[maps]/`: conteúdo de mapas herdado; cada mapa deve ser revisado quanto a dimensão, interior, colisão, autoria e licença antes de ativar.
- `meka_spawn_test/` e `meka_teleport/`: recursos de teste independentes. Não são o núcleo do gamemode.
- `docs/`: documentação, inventário, instalação e testes.
- `distribution/windows/`: arquivos e instruções destinados ao pacote Windows; não contém o executável do MTA nem segredos.

## Ordem planejada de inicialização

1. Banco de dados e serviço necessário (quando a versão integrada for ativada).
2. Dependências declaradas nos `meta.xml`.
3. Gamemode/base e serviços centrais.
4. Login e criação de personagem.
5. Interface/HUD.
6. Mapas e mundo.
7. empregos, facções, veículos, imóveis e inventário.
8. administração e ferramentas de operação.

A ordem definitiva será confirmada pelos `meta.xml`, configurações e testes de inicialização. Não usar `start all` como substituto de uma lista de dependências validada.

## Segurança e instalação

- Fazer backup completo do servidor antes de qualquer atualização.
- Nunca substituir `acl.xml`, `mtaserver.conf` ou banco de dados sem comparar e mesclar as configurações.
- Não colocar senhas, tokens, IPs privados ou dados de jogadores no Git.
- Usar uma conta administrativa individual e senha forte.
- Testar primeiro em uma cópia local, com acesso restrito.
- Não abrir portas públicas enquanto login, permissões, banco e recursos não forem verificados.

## Status

Esta é a arquitetura-alvo, não uma declaração de que todos os módulos estão implementados. Cada pasta de sistema só será distribuída quando tiver arquivos reais, dependências documentadas e teste registrado.
