# Auditoria do Orca

Feita em 29/12/2026, no app instalado no computador do André, só olhando. Nenhum agente foi rodado e nenhum projeto foi mudado.

## O que o app tem

| Parte | O que vimos | Nota | Guará |
|---|---|---|---|
| Menu lateral | Buscar, Tarefas, Automações, Mobile e projetos com seus worktrees | 9 | Igual na ideia |
| Abas | Terminal, arquivo e outros tipos na mesma fileira. Cada worktree guarda as suas | 10 | Separado em telas. O deles é melhor |
| Painel direito | Quatro abas: Arquivos, Sessões, Git e Checagens | 10 | Espalhado em Projeto, Entrega e Histórico. O deles é melhor |
| Sessões | Acha as conversas antigas dos agentes no computador (218 aqui), busca e retoma | 10 | Não tínhamos assim |
| Git | Mensagem com IA, stage, commits e Criar PR no mesmo painel | 9 | Parecido, em mais telas |
| Checagens | Situação do PR ao lado do terminal | 8 | Parecido |
| Criar worktree | Uma janela: projeto, onde rodar, issue, PR ou branch, e o agente | 10 | Planejar tem mais passos |
| Quadro | Todo, In progress, In review e Done, com todos os projetos juntos | 7 | Parecido |
| Tarefas | Issues, PRs e projetos do GitHub, e Jira | 8 | Só GitHub |
| Automações | Quatro modelos prontos e histórico de execuções | 8 | Bots |
| Orquestração | Skill para agentes, profundidade de workers, fecha worker pronto | 8 | Fluxo visual |
| Editor | Markdown editável, busca por nome e conteúdo | 8 | Parecido |
| Busca | Conversas, terminais, worktrees, ajustes e ações em um lugar | 10 | Parecido |
| Ajustes | Contas, uso do computador, voz, SSH, celular, plugins e mais | 7 | Menos coisas |

A versão instalada não mostra "Bots" no menu, só Automações. Os menus que só abrem com o mouse na frente, como o "+" de nova aba, não foram vistos.

## O design

- Cinza neutro em três tons, sem cor de marca. Cor só para estado e Git.
- Linhas de 32 px, texto de 13 a 14 px, cantos de 6 a 10 px.
- Botão principal branco. Um por tela.
- Três colunas: projetos, abas e painel direito. As duas de fora fecham.
- Esqueleto cinza enquanto carrega.

## Onde ele é fraco

- Onze itens aparecem como "main". Só o nome do projeto diferencia.
- Muitos ajustes: mais de 20 páginas.
- Dicas que cobrem a tela ao abrir.
- Não vimos: regra que só libera o PR com testes e revisão de outra IA, memória de decisões compartilhada entre as IAs, nem medição do que economiza tokens.

## Dá para construir em cima dele?

- Licença MIT.
- Plugins em fase alfa. Podem ter painel, comandos e um processo Node com acesso total, depois que a pessoa aprova.
- A API muda rápido. Conferir a versão atual antes de escrever código.
- O plugin Dorca já faz plano, implementação e revisão por contrato. Tinha 11 instalações em dezembro de 2026. Ou seja, a ideia existe e a procura ainda não está provada.

Fontes: https://github.com/stablyai/orca, https://orca.dev/docs/plugins/overview, https://github.com/stablyai/orca/blob/main/docs/reference/plugin-authoring.md, https://orca.dev/plugins/nurollinsiii/dorca

## Recomendação (falta o André decidir)

Não refazer a IDE. O Guará vira um motor em Rust, por linha de comando, com um painel dentro do Orca:

1. Porta de aprovação: o PR só sai com testes e revisão da outra IA.
2. Memória de decisões que Claude e Codex leem.
3. Medição de custo por tarefa.

O motor não depende do Orca. Se o plugin não for suficiente, o app próprio usa o mesmo motor.
