# Coleta de mods públicos — MEKA CITY

Atualizado em 22/12/2026.

## Resultado desta rodada

### Infraestrutura escolhida: ModLoader Reborn
- Repositório: https://github.com/Fernando-A-Rocha/mta-modloader-reborn
- Release: https://github.com/Fernando-A-Rocha/mta-modloader-reborn/releases/latest
- Licença declarada do loader: GPL-3.0.
- Suporta substituição de veículos, skins e objetos por DFF/TXD/COL, organizados na pasta `mods`.
- O loader não fornece veículos; os modelos precisam ser obtidos separadamente.
- Requer revisão da versão e permissões antes de instalar. Não conceder ACL administrativa ampla.

### Modelos candidatos localizados

| Candidato | Conteúdo anunciado | Estado |
|---|---|---|
| Pack PMESP v3 Low Poly (Davi) | Palio Weekend, Gol G5 e uma skin | Página localizada; link direto para ZIP identificado, mas o host bloqueou o acesso automatizado. |
| Gol G5 convertido para MTA | Um Gol G5 | Página localizada; autoria indicada como desconhecida; link ShareMods. |
| Pack de carros leves MTA | 12 carros: DS3, Gol G3/G5/GTI, Kadett, Palio Weekend, Parati, Saveiro G3/G5, Uno e Voyage G6 | Link intermediário antigo; download não acessível nesta rodada. |

## Links das fontes

- Pack PMESP v3: https://www.mtabrasil.com.br/2020/09/pack-pmesp-v3-low-poly-leve-by-davi.html
- ZIP anunciado para PMESP v3: https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/pack_pmesp_v3_low_poly_leve_by_davi.zip
- Gol G5 MTA: https://www.mtabrasil.com.br/2019/02/veiculo-gol-g5.html
- Pack carros leves: https://www.mtabrasil.com.br/2017/10/pack-de-carros-leve-mta.html

## Regras de integração

1. Baixar o arquivo ZIP original para uma área de staging.
2. Inventariar conteúdo, tamanhos e hashes; procurar scripts executáveis e arquivos inesperados.
3. Confirmar que cada veículo contém DFF/TXD correspondentes e identificar o ID/nome de modelo.
4. Preparar uma cópia de trabalho e criar a estrutura MTA com meta.xml e carregador adequado.
5. Testar no servidor local antes de incluir no pacote principal.
6. Registrar créditos e fonte de cada modelo.

## Estado honesto

Nenhum modelo DFF/TXD foi baixado ou integrado nesta rodada. O link do ZIP do pack PMESP foi localizado, mas a tentativa de acesso automatizado retornou inacessível. O ModLoader Reborn é infraestrutura, não um pacote de carros. Não marcar nenhum veículo como instalado até a inspeção e o teste real.
