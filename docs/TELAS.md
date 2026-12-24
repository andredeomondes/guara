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

32 no total: 23 na primeira versão, 7 na segunda fase e 2 depois.

### Entrada

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T01 | Tela | Boas-vindas e diagnóstico: login, Git e versões | Primeira versão |
| T02 | Tela | Início: projetos e o que precisa de você | Primeira versão |
| T03 | Tela | Novo projeto: zero, base pronta ou pasta existente | Primeira versão |
| T04 | Diálogo | Confiar neste repositório? | Primeira versão |
| T05 | Tela | Entrevista e plano | Primeira versão |
| T06 | Tela | Time recomendado: agentes, skills, custo e motivo | Primeira versão |

### Trabalho

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T07 | Tela | Canvas do fluxo, ao vivo | Primeira versão |
| T08 | Painel | Inspetor do bloco: papel, modelo, skills, limites | Primeira versão |
| T09 | Tela | Quadro de tarefas | Primeira versão |
| T10 | Painel | Detalhe da tarefa e critérios de aceite | Primeira versão |
| T11 | Tela | Sessão do agente: conversa e terminal | Primeira versão |
| T12 | Painel | Precisa de você: perguntas e aprovações | Primeira versão |
| T14 | Diálogo | Busca e comandos (Ctrl+K) | Primeira versão |
| T30 | Tela | Memória do projeto: decisões e contratos | Primeira versão |
| T13 | Tela | Conselho: debate entre IAs | Segunda fase |

### Revisão e entrega

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T15 | Tela | Diff com comentários para o agente | Primeira versão |
| T16 | Painel | Checagens antes do merge | Primeira versão |
| T17 | Tela | Repositório: PRs, CI e falhas | Segunda fase |
| T18 | Tela | Deploy, ambientes e rollback | Segunda fase |

### Qualidade

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T19 | Tela | Painel de custo e qualidade | Primeira versão |
| T20 | Tela | Execução passo a passo | Primeira versão |
| T21 | Tela | Evals: casos e resultados | Primeira versão |
| T22 | Tela | Laboratório RAG: comparar buscas e prompts | Segunda fase |
| T23 | Tela | Segurança: achados e correções | Segunda fase |
| T24 | Tela | Teste de carga | Segunda fase |

### Biblioteca

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T25 | Tela | Skills: recomendadas, oficiais e comunidade | Primeira versão |
| T26 | Tela | Agentes: padrão e os seus | Primeira versão |
| T27 | Tela | MCPs e permissões | Segunda fase |
| T28 | Tela | Bases prontas | Depois |
| T29 | Tela | Criador de skills e MCPs | Depois |

### Aplicativo

| Código | Tipo | Tela | Fase |
|---|---|---|---|
| T31 | Tela | Configurações: contas, limites, aparência | Primeira versão |
| T32 | Diálogo | Atualização disponível e novidades | Primeira versão |

## 4. Navegação

- **Lateral:** Início, Trabalho, Revisão, Qualidade, Biblioteca. Configurações embaixo.
- **Trabalho:** alterna entre canvas e quadro. São duas visões das mesmas tarefas.
- **Topo:** projeto, gasto da execução, teto e botão de pausa.
- **Direita:** painel do item selecionado.
- **Rodapé:** uso do plano Claude e Codex.

## 5. Estados que toda tela precisa ter

Vazio, carregando, trabalhando, precisa de você, erro, pausado, teto de gasto atingido, sem internet e sem login.

## 6. O que não copiar agora

Celular, servidores remotos, navegador embutido, robôs de chat, editor completo e dezenas de agentes compatíveis. São caros de manter e não são o nosso diferencial.

## 7. Skills para planejar as telas

| Passo | Skill | Resultado |
|---|---|---|
| 1 | `wayfinder` | Mapa das decisões do produto |
| 2 | `grill-with-docs` | Regras e termos de cada tela |
| 3 | `prototype` | Protótipo descartável |
| 4 | `impeccable` (`shape` e `critique`) | Direção visual e crítica |
| 5 | `to-spec` | Especificação por tela |
| 6 | `to-tickets` | Tarefas com dependências |
