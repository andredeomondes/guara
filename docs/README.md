# Documentos

## Por onde começar

1. [CONTEXTO.md](CONTEXTO.md): o que é, para quem e onde estamos.
2. [produto/mvp.md](produto/mvp.md): o que vamos construir primeiro.
3. [arquitetura/visao-geral.md](arquitetura/visao-geral.md): como as partes se encaixam.
4. [adr/](adr/README.md): as decisões caras e o motivo de cada uma.

## Todas as pastas

| Pasta | O que mora nela |
|---|---|
| **produto/** | O que o Guará faz e para quem |
| **arquitetura/** | Como o Guará funciona por dentro |
| **adr/** | Por que escolhemos o que é caro de mudar |
| **pesquisa/** | O que olhamos lá fora, com data e fonte |
| **historico/** | Registros de um dia. Não são atualizados |
| **marca/** | Logo, nome e ícones |
| **imagens/** | Telas usadas no README |
| **agents/** | Ajustes que as skills do Matt Pocock leem |

### produto/

| Preciso de | Abra |
|---|---|
| Entender a visão e as formas de começar | [visao.md](produto/visao.md) |
| Ler o MVP, com histórias, falhas e testes | [mvp.md](produto/mvp.md) |
| Saber a ordem do que vem depois | [roteiro.md](produto/roteiro.md) |
| Achar um requisito (RF) e a tela dele | [requisitos.md](produto/requisitos.md) |
| Ver o que cada área faz | [funcionalidades.md](produto/funcionalidades.md) |
| Achar uma tela (T) | [telas.md](produto/telas.md) |
| Seguir o visual, a navegação e o movimento | [design.md](produto/design.md) |
| Saber o que foi decidido e o que está em aberto | [decisoes.md](produto/decisoes.md) |

### arquitetura/

| Preciso de | Abra |
|---|---|
| Ver as partes, os agentes e as tecnologias | [visao-geral.md](arquitetura/visao-geral.md) |
| Entender como uma tarefa anda | [esteiras.md](arquitetura/esteiras.md) |
| Entender memória e economia de tokens | [memoria.md](arquitetura/memoria.md) |
| Entender contas pessoais e de empresa | [contas.md](arquitetura/contas.md) |
| Conferir as regras de segurança | [seguranca.md](arquitetura/seguranca.md) |

### pesquisa/

[Concorrentes](pesquisa/concorrentes.md) · [Orca](pesquisa/orca.md) · [Economia de tokens](pesquisa/economia-de-tokens.md) · [Skills](pesquisa/skills.md) · [Ferramentas de design](pesquisa/ferramentas-de-design.md)

### Outros

- [abrir-ao-publico.md](abrir-ao-publico.md): o que falta agora que o projeto abriu.
- [Glossário](../GLOSSARY.md): o nome certo de cada coisa.
- Os requisitos desenhados em 24/12/2026 estão em `historico/`. Abra em [excalidraw.com](https://excalidraw.com). As fases ali são antigas.

## Regras para não virar bagunça

1. **Cada informação mora em um lugar só.** Nos outros, um link.
2. **Dois documentos discordam?** Vale a ADR mais nova, depois `decisoes.md`. Corrija o que ficou velho no mesmo PR.
3. **Pesquisa tem data e fonte.** Passou muito tempo, confira de novo antes de usar.
4. **Histórico não se edita.**
5. **Documento novo entra neste índice.** Se não couber em nenhuma pasta, talvez não precise existir.
