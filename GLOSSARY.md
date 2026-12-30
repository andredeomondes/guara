# Glossário

Um nome para cada coisa, igual na tela, nos documentos e na conversa. Os nomes no código são proposta, para fechar na primeira revisão.

| Termo | O que é | No código | Evite |
|---|---|---|---|
| Projeto | A pasta com Git em que a pessoa trabalha | `Project` | workspace |
| Tarefa | Um pedido com resultado claro, que vira um PR | `Task` | ticket |
| Agente | Uma IA com um papel, executada pelo Claude Code ou pelo Codex | `Agent` | bot |
| Sessão | Uma conversa de um agente, do começo ao fim | `Session` | chat |
| Cópia | Pasta separada do projeto onde um agente escreve. É um worktree do Git | `Worktree` | clone |
| Fluxo | O desenho de como a tarefa anda: blocos, linhas e voltas | `Flow` | pipeline |
| Bloco | Um passo do fluxo | `Node` | etapa |
| Volta | Linha que devolve o trabalho para corrigir, com limite de vezes | `Loop` | retry |
| Teto | Limite de gasto, tempo ou tentativas | `Limit` | budget |
| Harness | O que prepara os agentes em um projeto, guardado em `.guara/` | `Harness` | config |
| Decisão | Escolha aprovada por uma pessoa, que vale para as próximas tarefas | `Decision` | regra |
| Lição | Erro que não deve se repetir | `Lesson` | nota |
| Entrega | Resumo que um agente passa para o próximo | `Handoff` | contexto |
| Conselho | Mais de uma IA opinando sobre a mesma dúvida | `Council` | votação |
| Bot | Trabalho agendado, que roda sem alguém pedir | `Bot` | automação |
| Skill | Instruções prontas para um tipo de trabalho | `Skill` | plugin |
| Perfil | Conjunto de contas e ajustes, como Pessoal e Empresa | `Profile` | usuário |
| Guarazinho | O ajudante do app. Explica e leva até a tela. Não aprova nem gasta | `Helper` | assistente |
