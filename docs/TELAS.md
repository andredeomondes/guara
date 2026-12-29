# Guará: guia de telas

Levantamento de 24/12/2026, a partir dos sites, da documentação e das demonstrações dos apps. Não instalei os aplicativos, então telas internas não documentadas podem faltar. "Não encontrei" não significa que o recurso não exista.

## 1. O que cada app tem

### Maestri
- **Estrutura:** áreas de trabalho e espaços na lateral, canvas no centro.
- **Canvas:** terminais, notas, árvore de arquivos, navegador embutido (Portals), desenho e conexões entre agentes.
- **Barra flutuante:** seleção, terminal, nota, anexo, texto e desenho. Zoom e minimapa no canto.
- **Agentes:** conversa, compositor de prompts, papéis, grupos (Bands) e modo Maestro.
- **Outros:** busca (Batuta), rotinas, cópias isoladas (Floors), ambientes, controle remoto e assistente Ombro.

### Orca
- **Estrutura:** projetos e worktrees na lateral, abas e painéis divididos, uso no rodapé.
- **Agentes:** conversa ou terminal, histórico, orquestração e troca de contas.
- **Revisão:** diff com comentários, commit, envio, PR e checagens. Issues do GitHub, Linear e Jira.
- **Edição:** editor de código, markdown, visualizadores e arquivos.
- **Outros:** navegador com modo design, robôs, automações, plugins, caixa de avisos, celular, SSH e gerenciador de recursos.
- **Configurações:** geral, repositório, atalhos, limpeza e orquestração.

### Octo
- **Estrutura:** máquina, sessões e agentes na lateral. Visão em quadro, lista ou grade.
- **Quadro:** Precisa de você, Trabalhando, Pronto e Parado.
- **Cartão:** projeto, branch, atividade, subagentes, linhas alteradas, tempo, diff e "revisar e juntar".
- **Campo de tarefa:** pasta, agente, worktree e iniciar.
- **Outros:** orquestrador, corrida entre agentes, comparação, saída de testes, uso do plano e celular.

### Outras referências
- **Conductor:** aba de checagens com Git, CI, deploy, comentários e pendências que bloqueiam o merge.
- **Langfuse:** passos da execução, sessões, painéis de custo, conjuntos de teste, experimentos, laboratório de prompts e revisão humana.

## 2. Comparação

| Recurso | Maestri | Orca | Octo | Guará |
|---|---|---|---|---|
| Canvas com conexões | Sim | Não encontrei | Não encontrei | Sim |
| O desenho é o fluxo que executa, com limites | Não encontrei | Não encontrei | Não encontrei | Sim |
| Quadro por estado dos agentes | Não encontrei | Não encontrei | Sim | Sim |
| Conversa e terminal | Sim | Sim | Terminal | Sim |
| Diff com comentários ao agente | Não encontrei | Sim | Só o diff | Sim |
| Uso do plano | Não encontrei | Sim | Sim | Sim |
| Custo em dólar por etapa | Não encontrei | Não encontrei | Não encontrei | Sim |
| Entrevista e plano | Não encontrei | Não encontrei | Não encontrei | Sim |
| Recomenda time e skills com motivo | Não encontrei | Não encontrei | Não encontrei | Sim |
| Evals do produto criado | Não encontrei | Não encontrei | Não encontrei | Sim |
| Celular | Sim | Sim | Sim | Depois |
| Navegador embutido | Sim | Sim | Não encontrei | Depois |

## 3. Telas do Guará

65 no total: 40 na primeira versão, 17 na segunda fase e 8 depois.

Na primeira versão, 25 estão desenhadas, 1 em parte e 14 faltam. Os códigos antigos (T01 a T32) não mudaram.

### Entrar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T01 | Tela | Primeiro uso: só aparece se faltar algo | Primeira versão | Desenhada |
| T02 | Tela | Início: projetos e o que precisa de você | Primeira versão | Desenhada |
| T03 | Tela | Novo projeto: da ideia à proposta | Primeira versão | Desenhada |
| T04 | Diálogo | Confiar nesta pasta? | Primeira versão | Desenhada |
| T33 | Tela | Pasta aberta: o que o Guará encontrou | Primeira versão | Desenhada |
| T34 | Tela | Ajustes do projeto: comandos, regras e limites | Primeira versão | Falta |

### Planejar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T05 | Tela | Entrevista e plano | Primeira versão | Desenhada |
| T06 | Tela | Time recomendado e custo | Primeira versão | Desenhada |
| T09 | Tela | Quadro de tarefas | Primeira versão | Desenhada |
| T10 | Painel | Detalhe da tarefa e critérios de aceite | Primeira versão | Falta |
| T35 | Diálogo | O plano mudou: o que fazer? | Primeira versão | Falta |

### Trabalhar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T07 | Tela | Canvas do fluxo, ao vivo | Primeira versão | Desenhada |
| T62 | Tela | Montar o time com ajuda da IA | Primeira versão | Desenhada |
| T08 | Painel | Bloco selecionado: IA, modelo, skills e limites | Primeira versão | Desenhada |
| T11 | Tela | Conversa e terminal do agente | Primeira versão | Desenhada |
| T12 | Painel | Precisa de você: perguntas e aprovações | Primeira versão | Em parte |
| T36 | Tela | Worktrees: agente, branch e mudanças de cada um | Primeira versão | Desenhada |
| T37 | Tela | Terminais lado a lado: Claude, Codex e projeto | Primeira versão | Desenhada |
| T38 | Diálogo | Retomar depois de uma queda | Primeira versão | Falta |
| T14 | Diálogo | Busca e comandos (Ctrl+K) | Primeira versão | Falta |
| T39 | Tela | Editor de código com o agente ao lado | Segunda fase | Desenhada |
| T40 | Tela | Prévia do app, apontando o que mudar | Segunda fase | Falta |
| T13 | Tela | Conselho: debate entre as IAs | Segunda fase | Falta |
| T65 | Tela | Grafo de um projeto feito com LangGraph | Segunda fase | Falta |
| T41 | Tela | Corrida: a mesma tarefa em duas IAs | Depois | Falta |

### Design

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T42 | Tela | Aprovar o design antes do código | Segunda fase | Falta |
| T43 | Tela | Conectar Claude Design, Figma ou Paper | Segunda fase | Falta |
| T44 | Tela | Estilo do projeto: cores, letras e peças | Segunda fase | Falta |

### Revisar e juntar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T15 | Tela | Mudanças com comentários para o agente | Primeira versão | Desenhada |
| T16 | Painel | Checagens antes de aprovar | Primeira versão | Desenhada |
| T45 | Tela | Resolver conflito entre dois agentes | Primeira versão | Desenhada |
| T46 | Diálogo | Juntar e apagar o worktree | Primeira versão | Falta |
| T17 | Tela | Repositório: PRs, issues e CI | Segunda fase | Falta |

### Entregar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T47 | Tela | Montar o CI: escolher as checagens | Primeira versão | Falta |
| T48 | Tela | CI/CD em blocos, do teste ao deploy | Segunda fase | Falta |
| T49 | Painel | CI falhou: mandar um agente corrigir | Segunda fase | Falta |
| T18 | Tela | Deploy, ambientes e rollback | Segunda fase | Falta |
| T50 | Tela | Variáveis e segredos por ambiente | Segunda fase | Falta |
| T51 | Tela | Infra: serviços, banco, domínio e custo | Depois | Falta |

### Histórico e memória

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T52 | Tela | Histórico compartilhado e troca de IA | Primeira versão | Desenhada |
| T30 | Tela | Memória do projeto, com a sua aprovação | Primeira versão | Desenhada |

### Qualidade e custo

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T19 | Tela | Custo e qualidade | Primeira versão | Desenhada |
| T53 | Tela | Economia de tokens | Primeira versão | Desenhada |
| T20 | Tela | Execução passo a passo | Primeira versão | Falta |
| T21 | Tela | Evals: casos e resultados | Primeira versão | Falta |
| T22 | Tela | Laboratório RAG | Segunda fase | Falta |
| T23 | Tela | Segurança: achados e correções | Segunda fase | Falta |
| T24 | Tela | Teste de carga | Segunda fase | Falta |

### Biblioteca

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T25 | Tela | Skills: sugeridas, oficiais e comunidade | Primeira versão | Desenhada |
| T54 | Tela | Página da skill: origem, licença e permissões | Primeira versão | Desenhada |
| T26 | Tela | Agentes: os prontos e os seus | Primeira versão | Falta |
| T55 | Tela | Criar agente: papel, modelo, skills e limites | Primeira versão | Desenhada |
| T27 | Tela | MCPs e permissão por ferramenta | Segunda fase | Falta |
| T56 | Tela | Meus fluxos e times salvos | Segunda fase | Falta |
| T28 | Tela | Bases prontas | Depois | Falta |
| T29 | Tela | Criar skill ou MCP | Depois | Falta |

### Bots e equipe

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T57 | Tela | Bots: pedidos e regras | Depois | Desenhada |
| T58 | Tela | Criar bot: quando começa e o que pode | Depois | Falta |
| T59 | Tela | Equipe: quem muda, aprova e publica | Depois | Desenhada |

### Aplicativo

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T31 | Tela | Configurações: contas, limites e aparência | Primeira versão | Falta |
| T63 | Tela | Perfis e contas: empresa e pessoal | Primeira versão | Desenhada |
| T64 | Tela | Seus aparelhos: continuar de outro lugar | Depois | Falta |
| T60 | Tela | Privacidade: o que sai do computador | Primeira versão | Falta |
| T61 | Painel | Avisos e menu ao lado do relógio | Primeira versão | Falta |
| T32 | Diálogo | Atualização e novidades | Primeira versão | Falta |

## 4. Navegação

- **Lateral:** Início, Trabalho, Revisão, Qualidade, Biblioteca. Configurações embaixo.
- **Trabalho:** alterna entre canvas e quadro. São duas visões das mesmas tarefas.
- **Topo:** projeto, gasto da execução, teto e botão de pausa.
- **Direita:** painel do item selecionado.
- **Rodapé:** uso do plano Claude e Codex.

## 5. Estados que toda tela precisa ter

Vazio, carregando, trabalhando, precisa de você, erro, pausado, teto de gasto atingido, sem internet e sem login.

## 6. O que não copiar agora

Celular, servidores remotos, robôs em Slack ou e-mail e dezenas de agentes compatíveis. São caros de manter e não são o nosso diferencial.

Editor, prévia do app, bots e equipe entraram no mapa, mas ficam fora da primeira versão.

## 7. Skills para planejar as telas

| Passo | Skill | Resultado |
|---|---|---|
| 1 | `wayfinder` | Mapa das decisões do produto |
| 2 | `grill-with-docs` | Regras e termos de cada tela |
| 3 | `prototype` | Protótipo descartável |
| 4 | `impeccable` (`shape` e `critique`) | Direção visual e crítica |
| 5 | `to-spec` | Especificação por tela |
| 6 | `to-tickets` | Tarefas com dependências |

## 8. Jornadas

Decisões da entrevista com o André. As jornadas 2 a 7 ainda vão ser fechadas.

### Jornada 1: criar ou abrir um projeto ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| A primeira tela é "por onde começar". A checagem só aparece se faltar algo | Quem já tem tudo não perde tempo |
| O mínimo é Git e uma IA. O GitHub é pedido no primeiro PR | Ninguém trava na porta |
| Do zero, a ideia vem primeiro. O Guará propõe nome, pasta e base | Iniciante não sabe escolher a base |
| Em pasta existente, o Guará só lê depois do "confio". Cria `.guara/` só com aceite | Não mexe no projeto sem avisar |

| Tela | Objetivo | Mostra | Ações | Estados |
|---|---|---|---|---|
| T01 Primeiro uso | Resolver o que falta | Git, Claude e Codex, com o que fazer em cada um | Entrar, checar de novo, continuar | Tudo certo (não aparece), falta Git, nenhuma IA, login falhou |
| T03 Novo projeto | Ir da ideia ao projeto | Campo da ideia e, depois, nome, pasta e base propostos | Trocar qualquer item, criar | Vazio, pensando, proposta, pasta já existe, erro ao criar |
| T04 Confiar nesta pasta? | Evitar rodar código de estranhos | Caminho, origem e o que fica bloqueado até confiar | Confiar, abrir só para ler, cancelar | Pasta nova, já confiada |
| T33 Pasta aberta | Conferir se o Guará entendeu | Tecnologia, comando de teste e regras que já existem | Corrigir, aceitar `.guara/`, seguir sem criar | Lendo, encontrado, não reconhecido, sem Git, mudanças não salvas |

Falta decidir: o que fazer com pasta sem Git, mudanças não salvas e login que falha.

### Rodada 2: decisões gerais ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| Aprovar o design só quando a tarefa cria ou muda uma tela | Tarefa de backend não para à toa |
| Skills, agentes e MCPs em uma biblioteca só, instalados por projeto, com permissões à vista | Uma busca só, como as extensões do VS Code |
| Dá para assumir o terminal de um agente. Ele pausa e volta depois | Os dois nunca mexem juntos |
| CI/CD e infra: o Guará escreve os arquivos, a pessoa aprova e outro serviço roda | O projeto funciona sem o Guará |
| Tudo roda no computador da pessoa e o código é aberto | Sem servidor nosso, sem conta no Guará |
| A IA pode montar e ajustar o time de agentes, explicando cada escolha | Iniciante não começa de uma tela vazia |
| Perfis separados, como Empresa e Pessoal, com contas, memória e gastos próprios | O código da empresa não vai para a conta pessoal |

**Perfis:** cada perfil usa uma pasta própria para o login, com `CLAUDE_CONFIG_DIR` no Claude Code e `CODEX_HOME` no Codex. O Guará não copia nem lê senhas. Falta testar no Windows. Trocar de perfil serve para separar trabalho e vida pessoal, não para fugir do limite do plano.

**Sugestões ainda sem resposta 💡**

- LangGraph e LangChain não entram no motor, que é em Rust. Entram como tipo de projeto: base pronta e, na segunda fase, ver o grafo (T65).
- Aparelhos: o que vale para todos vai pelo Git. Continuar uma tarefa em outro computador fica para depois (T64).

## 9. Ferramentas de design

Checado em 29/12/2026, na documentação de cada uma.

| Ferramenta | Claude Code | Codex | Como entra |
|---|---|---|---|
| Skill `frontend-design` | Sim | A conferir | Biblioteca de skills |
| Figma | Lê e escreve | Lê e escreve | MCP oficial. Escrever pede plano pago |
| Paper | Lê e escreve | Lê e escreve | MCP do Paper Desktop, que precisa estar aberto |
| Claude Design | Comandos `/design` e `/design-sync` | Não encontrei | Só pelo Claude |

Fontes: [Figma](https://developers.figma.com/docs/figma-mcp-server/write-to-canvas), [Paper](https://paper.design/docs/mcp), [Claude Design](https://thenewstack.io/anthropic-claude-design-overhaul/).
