# Glossário

Um nome para cada coisa, igual na tela, nos documentos e na conversa. Os nomes no código são proposta, para fechar na primeira revisão.

| Termo | O que é | No código | Evite |
|---|---|---|---|
| Projeto | A pasta com Git em que a pessoa trabalha | `Project` | workspace |
| Tarefa | Um pedido com resultado claro, que vira um PR | `Task` | ticket |
| Agente | Uma IA com um papel, executada pelo Claude Code ou pelo Codex | `Agent` | bot |
| Sessão | Uma conversa de um agente, do começo ao fim | `Session` | chat |
| Cópia | Pasta separada do projeto onde um agente escreve. É um worktree do Git | `Worktree` | clone |
| Esteira | A receita de uma tarefa: os passos, a ordem e os limites. Pode ser um modelo pronto ou uma da pessoa | `Pipeline` | workflow, processo |
| Fluxo | Uma esteira andando em uma tarefa, com o estado de cada passo | `Run` | execução |
| Passo | Uma parte da esteira, com quem faz, prova, limite e o que fazer se falhar | `Step` | bloco, etapa |
| Prova | O que mostra que um passo terminou, conferido pelo Guará e não pelo agente | `Proof` | critério, check |
| Tamanho | Pequena, média ou grande. Define a esteira sugerida para a tarefa | `Size` | complexidade |
| Volta | Linha que devolve o trabalho para corrigir, com limite de vezes | `Loop` | retry |
| Teto | Limite de gasto, tempo ou tentativas | `Limit` | budget |
| Modo | Quanto o agente faz sem perguntar: Perguntar tudo, Livre na cópia ou Livre total | `Mode` | permissão |
| Trava | O que pede o sim da pessoa em qualquer modo | `Guard` | guardrail |
| Motor | O programa sem janela que é dono dos terminais, dos testes e do banco | `Engine` | servidor, daemon |
| Janela | O app que a pessoa vê. Mostra e manda pedidos ao motor | `App` | cliente |
| Harness | O que prepara os agentes em um projeto, guardado em `.guara/` | `Harness` | config |
| Decisão | Escolha aprovada por uma pessoa, que vale para as próximas tarefas | `Decision` | regra |
| Lição | Erro que não deve se repetir | `Lesson` | nota |
| Entrega | Resumo que um agente passa para o próximo | `Handoff` | contexto |
| Conselho | Mais de uma IA opinando sobre a mesma dúvida | `Council` | votação |
| Bot | Trabalho agendado, que roda sem alguém pedir | `Bot` | automação |
| Skill | Instruções prontas para um tipo de trabalho | `Skill` | plugin |
| Perfil | Conjunto de contas e ajustes, como Pessoal e Empresa. Cada projeto pertence a um | `Profile` | usuário, conta |
| Conta | Um login em uma IA. Um perfil tem no máximo uma de cada | `Account` | perfil |
| Guarazinho | O ajudante do app. Explica e leva até a tela. Não aprova nem gasta | `Helper` | assistente |

**Esteira ou fluxo?** A esteira é a receita guardada. O fluxo é ela sendo usada em uma tarefa. Telas e requisitos mais antigos ainda dizem "bloco" onde agora se diz "passo".
