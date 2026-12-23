# MEKA CITY — Coleta de mods públicos (rodada 08)

Data: 22/12/2026  
Alvo: MTA:SA 1.6. Foco em recursos de transporte, caminhões e reboque; priorizar recursos MTA nativos em vez de mods CLEO/ASI de single-player.

## Recursos e candidatos

| Categoria | Recurso | Fonte | Resultado da triagem |
|---|---|---|---|
| Transporte público | SISTEMA DE ÔNIBUS MTA:SA, publicado em 05/09/2026 no MTA Resources 1.6 | https://www.mtaresources.com.br/resource/258-sistema-de-onibus-mta-sa | Parece ser um resource MTA recente, mas o acesso ao download exige entrar com Discord. Não foi possível inspecionar os arquivos nem confirmar licença, dependências ou compatibilidade prática. Não integrar até obter pacote e revisar. |
| Trabalho de ônibus | bus job, autor Willbriggs, publicado na comunidade oficial MTA | https://community.multitheftauto.com/index.php?id=2588&p=resources&s=details | Resource público antigo e descrito como versão desatualizada do SAUR RPG. Paga por checkpoints e depende de equipe/markers; serve como referência ou base de laboratório, não como sistema premium pronto. |
| Trabalho de ônibus | bus_job[eng]_byastari, autor Astarizzz | https://community.multitheftauto.com/index.php?id=5271&p=resources&s=details | Resource público antigo; salário por percurso circular. Requer revisão de código, localização, economia e compatibilidade antes de considerar. |
| Guincho / reboque | Car Tow System Resource, autor Furkeen#5811, veículo Packer ID 443, pacote de 3 MB com links Yandex e Google Drive | https://sparrow-mta.blogspot.com/2021/03/mta-sa-cekici-sistemi-scripti-car-tow.html | Candidato funcional para mecânicos/guincho. Fonte em turco e download externo; inspecionar scripts, IDs, dependências e comportamento de anexação antes de testar. |
| Transporte de carga | Trabajo Busetero, autor mcnciolas208, resource MTA | https://community.multitheftauto.com/index.php?id=18829&p=resources&s=details | Apesar do nome, descrição indica selecionar caminhão/carga e entregar em destino; link externo do autor inclui complementos. Pode virar trabalho de transportadora após adaptação e revisão. |
| Caminhão / carreta | Trabalho de caminhão Kraus | https://www.mtabrasil.com.br/2018/06/trabalho-de-caminhao.html | Página informa autores desconhecidos para caminhão e trailer; comentário relata bug em que a carreta não é destruída. Não priorizar sem corrigir e identificar os modelos. |
| Emergência | Sistema SAMU + aplicativo, comandos /192 e /cancelar, ACL Samu | https://www.mtabrasil.com.br/2021/10/sistema-samu-aplicativo.html | A página oferece download, mas a senha está em vídeo. Não foi possível inspecionar o pacote. Nunca conceder ACL Admin; verificar código e permissões antes de usar. |
| Base de RP | vRoleplay (eXo-OpenSource), código Lua no GitHub | https://github.com/eXo-OpenSource/mta-gamemode | Projeto amplo com transporte público, resgate, mecânica e guincho. Licença AGPL-3.0 já registrada no projeto. Usar como referência/integração consciente, não copiar módulos isolados sem suas dependências. |

## Decisões

1. Primeiro candidato a laboratório: Car Tow System, mas somente após baixar por canal confiável e inspecionar os arquivos.
2. Para ônibus, o sistema publicado em 2026 parece promissor, porém está atrás de login Discord; não contornar acesso nem afirmar que o download está disponível publicamente.
3. Os resources antigos da comunidade oficial MTA podem ser usados como referência, mas precisam de revisão de código, adaptação de economia e testes em MTA 1.6.
4. O trabalho Kraus fica em espera devido à autoria desconhecida dos veículos e ao bug relatado com a carreta.
5. Nenhum arquivo desta rodada foi baixado, extraído, executado, testado ou instalado.

## Próxima etapa

Quando houver um ZIP/RAR obtido legitimamente, executar o inventariador read-only do projeto para listar arquivos, hashes, scripts e possíveis executáveis; depois revisar manualmente meta.xml, ACL e dependências antes de copiar para o laboratório MEKA.
