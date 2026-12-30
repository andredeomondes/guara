# Concorrentes

Levantamento de 24/12/2026, a partir dos sites, da documentação e das demonstrações dos apps. Não instalei os aplicativos, então telas internas não documentadas podem faltar. "Não encontrei" não significa que o recurso não exista. O Orca foi auditado depois, instalado: ver [orca.md](orca.md).

## O que cada app tem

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

## Comparação

"Sim" na coluna do Guará quer dizer planejado, não pronto.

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

## O que não copiar agora

Celular, servidores remotos, robôs em Slack ou e-mail e dezenas de agentes compatíveis. São caros de manter e não são o nosso diferencial.

Editor, prévia do app, bots e equipe entraram no mapa, mas ficam fora do MVP.
