# Frota brasileira MEKA CITY — seleção e integração

## Objetivo
Substituir gradualmente os cinco veículos originais provisórios do catálogo da concessionária por veículos brasileiros convertidos corretamente para MTA:SA 1.6. A seleção prioriza identidade visual urbana brasileira, qualidade do modelo, estabilidade, autoria identificável e permissão de uso/redistribuição.

## Estado atual
- O catálogo de `meka_garage` ainda usa modelos originais do GTA:SA: Primo, Sentinel, Buffalo, Sultan e Banshee.
- Nenhum DFF/TXD/COL de veículo brasileiro foi importado ou validado neste commit.
- As páginas listadas abaixo são referências para triagem; não são autorização de redistribuição.
- Não integrar ZIP protegido por senha, arquivo executável, instalador, resource compilado sem fonte ou mod com autoria/licença não verificável.

## Candidatos encontrados
| Veículo | Fonte | Informação disponível | Decisão |
|---|---|---|---|
| Saveiro GL | [MTA Brasil — Saveiro GL](https://www.mtabrasil.com.br/2017/03/mod-carro-saveiro-gl.html) | Publicação informa 1,56 MB e diz que o autor original consta nas configurações do mod. | Aguardar inspeção do ZIP, identificação do autor e permissão. |
| Saveiro Cross G6 | [MTA Brasil — Saveiro Cross Fixa](https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-cross-fixa.html) | Publicação identifica edição exclusiva por +Homer, ID 543, arquivo indicado como 9,58 MB; não declara permissão de redistribuição. | Contatar editor e confirmar direitos do modelo-base. |
| Saveiro G7 | [MTA Brasil — Saveiro G7](https://www.mtabrasil.com.br/2018/08/saveiro-g7.html) | Página lista download externo e postagem por [M]ister; autoria original não está clara no resumo. | Não integrar até esclarecer direitos. |
| Saveiro Surf fixa + som | [MTA Brasil — Saveiro Surf](https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-surf-fixasom-by-homer.html) | Publicação atribui edição a GRAVE BRASIL MUSIC / +Homer e declara que libera o trabalho mantendo créditos; autoria/licença do modelo-base ainda precisa ser confirmada. | Candidata prioritária para pedir autorização/confirmar créditos. |
| Saveiro G3 Paredão | [MTA Brasil — Saveiro G3 Paredão](https://www.mtabrasil.com.br/2015/12/mta-play-saveiro-g3-paredao.html) | Publicação atribui o trabalho a Dr 8!20; não informa licença explícita de redistribuição. | Candidata secundária; pedir autorização antes de empacotar. |
| Gol G4 | [MTA Brasil — Gol G4](https://www.mtabrasil.com.br/2019/02/veiculo-gol-g4.html) | Publicação indica autor desconhecido. | Rejeitado por enquanto: autoria não identificada. |
| Gol G5 | [MTA Brasil — Gol G5](https://www.mtabrasil.com.br/2019/02/veiculo-gol-g5.html) | Publicação indica autor desconhecido. | Rejeitado por enquanto: autoria não identificada. |
| Gol G5 com som | [MTA Brasil — Gol G5 com som](https://www.mtabrasil.com.br/2020/05/mtasa-gol-g5-com-som.html) | Publicação indica autor desconhecido e substituição do ID 410. | Rejeitado por enquanto: autoria não identificada. |

## Regras para aprovar um veículo
1. Obter os arquivos originais e ler o README/créditos incluídos.
2. Confirmar o autor do modelo e do trabalho de conversão para MTA.
3. Confirmar autorização de uso no servidor e redistribuição aos jogadores; se não houver licença explícita, pedir autorização ao titular.
4. Inspecionar o ZIP: somente arquivos necessários (DFF, TXD, COL, handling/documentação e scripts Lua legíveis). Não executar EXE, BAT, PowerShell, DLL ou instalador desconhecido.
5. Conferir se o modelo substitui um ID original ou usa ID customizado. Não reutilizar o mesmo ID para dois veículos.
6. Testar em MTA 1.6: carregamento, textura, colisão, rodas, handling, luzes, desempenho e sincronização com cliente.
7. Guardar créditos, origem, licença e hash dos arquivos no manifesto.
8. Só depois criar resource instalável e atualizar o catálogo da concessionária.

## Prévia visual na concessionária
- A prévia vetorial atual é apenas ilustrativa; não representa o modelo real.
- Quando um veículo for aprovado, capturar uma imagem de referência do modelo dentro do GTA/MTA e armazená-la no resource com autorização.
- O painel DX poderá exibir a miniatura por veículo usando um arquivo PNG/JPG incluído no resource.
- Não usar imagens de terceiros como se fossem capturas do modelo instalado.

## Estrutura planejada para cada veículo aprovado
```
[meka-vehicles]/
  meka_brazilian_fleet/
    meta.xml
    client.lua
    server.lua
    assets/
      vehicles/
        <nome_do_veiculo>.dff
        <nome_do_veiculo>.txd
        <nome_do_veiculo>.col
      previews/
        <nome_do_veiculo>.png
    CREDITS.md
    LICENSES.md
```

A estrutura acima é um padrão futuro, não indica que os arquivos de veículos já foram obtidos.

## Dependências técnicas
- Para modelos adicionados em IDs novos, avaliar Newmodels v6 Red e sua documentação antes de instalar.
- Para substituição de modelos originais, avaliar Modloader Reborn em laboratório isolado.
- Nunca conceder ACL Admin a um resource de terceiros. Revisar cada pedido de ACL individualmente.
- Manter o catálogo da concessionária separado do sistema de carregamento de modelos: preço/nome/ID comercial não devem ser confundidos com o ID técnico do modelo GTA/MTA.

## Resultado da investigação adicional
- A página da Saveiro GL aponta para uma publicação de Cabine Mods MTA e informa que o autor original está nas configurações do mod. A página de origem não ficou acessível na consulta atual; portanto, ainda não foi possível identificar o titular nem conferir o arquivo.
- A Saveiro Surf fixa + som é o candidato com declaração pública mais clara: o post atribui a edição a GRAVE BRASIL MUSIC / +Homer e afirma que libera o carro para uso, inclusive com personalização do servidor, desde que os créditos sejam mantidos. A declaração é relevante, mas não esclarece explicitamente se o editor detém os direitos de todos os componentes do modelo-base; por isso, a equipe ainda deve pedir confirmação antes de redistribuir o pacote. O post informa ID 605 e arquivo de 10,58 MB. A Saveiro Cross G6 também é editada por +Homer, ID 543, mas a publicação não apresenta a mesma declaração de liberação.
- A Saveiro G3 Paredão identifica Dr 8!20 como autor/postador, mas não declara uma licença de redistribuição.
- As Saveiros G2/G4 e algumas outras opções consultadas foram explicitamente listadas como autor desconhecido; ficam fora da seleção aprovada.

## Próxima validação necessária
Prioridade A: pedir confirmação por escrito a GRAVE BRASIL MUSIC / +Homer sobre a Saveiro Surf (ID 605), incluindo autorização para redistribuir os arquivos aos jogadores e confirmação de direitos do modelo-base. Prioridade B: identificar o autor original da Saveiro GL e solicitar autorização ao titular. A Saveiro Cross G6 fica em espera até autorização. Nenhuma delas deve ser integrada antes de confirmação e inspeção. Até receber resposta e inspecionar os arquivos, nenhuma delas deve ser integrada.


## Critério adicional da fonte de publicação
A própria página de envio do MTA Brasil informa que modificações de veículos/skins/armas podem ser recusadas quando não é identificada a relação do postador com o mod (por exemplo, criação ou edição), e que conversões simples não bastam. Também informa que publicações cujo download dependa apenas de Discord são rejeitadas. Isso reforça que a MEKA CITY deve exigir identificação dos autores originais e dos responsáveis pela edição/conversão, além de autorização específica para redistribuição: [MTA Brasil — Enviar Mods](https://site.mtabrasil.com.br/publicacoes/).

## Atualização da triagem — 22/12/2026
- **Saveiro Surf + Som (ID 605):** continua como primeira opção para contato, pois a publicação atribui a edição a GRAVE BRASIL MUSIC / +Homer e declara liberação mantendo créditos. Ainda falta confirmação de que o editor pode autorizar também o modelo-base e a distribuição dos arquivos pelo servidor. Fonte: [publicação da Saveiro Surf](https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-surf-fixasom-by-homer.html).
- **Saveiro GL:** a publicação informa que o autor original está nas configurações do mod, mas o arquivo ainda não foi obtido/inspecionado. Fonte: [publicação da Saveiro GL](https://www.mtabrasil.com.br/2017/03/mod-carro-saveiro-gl.html).
- **Saveiro G4/G2:** ficam descartadas enquanto a própria publicação indicar autor desconhecido. Fontes: [Saveiro G4](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g4.html) e [Saveiro G2](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g2.html).
- **Decisão:** nenhuma opção atualmente reúne evidência suficiente para ser empacotada e redistribuída pela MEKA CITY. Não houve download, inspeção de arquivos nem teste em jogo nesta etapa.


## Nova rodada de pesquisa — 22/12/2026

### Modelos brasileiros adicionais avaliados
| Modelo | Fonte | Resultado da triagem |
|---|---|---|
| Gol G3 | [MTA Brasil — Gol G3](https://www.mtabrasil.com.br/2014/12/gol-g3-mta.html) | Publicação antiga, sem titular/licença de redistribuição claramente identificados. Não aprovado. |
| Gol G4 | [MTA Brasil — Gol G4](https://www.mtabrasil.com.br/2018/12/gol-g4.html) | Autor desconhecido. Não aprovado. |
| Gol G4 (conversão) | [MTA Brasil — Gol G4](https://www.mtabrasil.com.br/2019/02/veiculo-gol-g4.html) | Autor desconhecido. Não aprovado. |
| Gol G5 | [MTA Brasil — Gol G5](https://www.mtabrasil.com.br/2019/02/veiculo-gol-g5.html) | Autor desconhecido. Não aprovado. |
| Saveiro G2 | [MTA Brasil — Saveiro G2](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g2.html) | Autor desconhecido. Não aprovado. |
| Saveiro G4 | [MTA Brasil — Saveiro G4](https://www.mtabrasil.com.br/2019/03/veiculo-saveiro-g4.html) | Autor desconhecido. Não aprovado. |
| Saveiro Cross G6 | [MTA Brasil — Saveiro Cross Fixa](https://www.mtabrasil.com.br/2018/06/mta-sa-saveiro-cross-fixa.html) | Edição atribuída a +Homer, mas sem declaração de redistribuição e sem confirmação dos direitos do modelo-base. Em espera. |

### Referências técnicas, não são pacotes de veículos
- [Newmodels v6 Red](https://github.com/Fernando-A-Rocha/mta-add-models): resource GPL-3.0 para carregar modelos em IDs novos; a documentação recomenda MTA 1.6 Nightly recente e cliente atualizado. Serve como infraestrutura, não fornece carros brasileiros nem licencia os modelos de terceiros.
- [ModLoader](https://github.com/Deltanic/ModLoader): ferramenta para carregar substituições de modelos; não é uma coleção de veículos e não concede direitos sobre os mods.
- [Eagle Loader](https://github.com/BlueEagle12/MTA-Eagle-Loader): sistema de streaming de mapas e assets; não fornece modelos brasileiros nem substitui a auditoria de licenças.

### Decisão desta rodada
Nenhum novo veículo foi aprovado. As publicações encontradas não demonstram autorização suficiente para hospedar e distribuir os arquivos aos jogadores. Permanecem como prioridades de contato a Saveiro Surf + Som (ID 605) e a Saveiro GL, sem integração até confirmação escrita, identificação dos titulares e inspeção técnica dos arquivos. Nenhum ZIP foi baixado, extraído ou testado nesta rodada.


## Execução da coleta — 22/12/2026

Foi adicionada a ferramenta `tools/download-meka-vehicle-packs.ps1` para baixar o ZIP público do pack de viaturas leves do MTA Brasil e colocá-lo em uma área de staging, com hash SHA-256 e inventário do ZIP. A ferramenta bloqueia a extração quando encontra extensões executáveis/scripts suspeitas e não instala automaticamente arquivos nos resources.

- Página do pack: https://www.mtabrasil.com.br/2020/08/mtasa-pack-de-viaturas-leves.html
- URL direta indicada pela publicação: https://site.mtabrasil.com.br/publicacoes/uploads/arquivos/mtasa_pack_de_viaturas_leves.zip
- Conteúdo anunciado: S10 PRF, Spin PMESP, Voyage GCM e Ranger PMERJ.
- O conversor/editor informa que as viaturas não foram criadas por ele; os comentários citam CentralMods e RetrKill0 como créditos. Os titulares originais ainda precisam ser identificados.
- Estado operacional nesta sessão: tentativa de download pela infraestrutura disponível falhou no acesso ao host do ZIP. Nenhum arquivo foi obtido, inspecionado, extraído ou instalado. A ferramenta está preparada para executar o download diretamente no Windows do servidor quando for possível rodá-la.
- Outros packs pesquisados: pack de carros leves de 88 MB e pack de motos de 25 MB. Os links de destino estão indisponíveis/obsoletos na consulta atual; não foram incluídos no downloader.

Comando no Windows, quando estiver no PC, a partir da raiz do repositório:
```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\download-meka-vehicle-packs.ps1"
```

A pasta `incoming` é apenas staging. Após o inventário e a inspeção dos arquivos, será feita a conversão para resources MTA e integração controlada na pasta `server/mods/deathmatch/resources/[meka-vehicles]`.
