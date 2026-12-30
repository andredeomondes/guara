# Ferramentas de economia de tokens

Conferido em 29/12/2026. A nossa regra está em [memoria.md](../arquitetura/memoria.md#economia-de-tokens): nada vem ligado sem provar que gasta menos por tarefa aprovada.

## O que decidimos

| Ferramenta | O que faz | Decisão |
|---|---|---|
| [CodeGraph](https://github.com/colbymchenry/codegraph) (MIT) | Mapa do código, atualizado a cada arquivo salvo. O autor mediu 44% menos custo. O único teste de fora achou 8%. Ocupa mais contexto em conversa longa | Testar primeiro, antes de fazer o nosso índice |
| [Graphify](https://github.com/safishamsi/graphify) (Apache 2.0) | Mapa de código e documentos | Só em projeto com muito documento |
| [RTK](https://github.com/rtk-ai/rtk) (Apache 2.0 e BUSL) | Encurta a saída dos comandos. Isso não é o mesmo que cortar a conta | Testar depois |
| [Caveman](https://github.com/JuliusBrussee/caveman) (Apache 2.0) | Respostas curtas. A [JetBrains](https://blog.jetbrains.com/ai/2026/07/speak-to-ai-agents-like-cavemen-tosave-tokens/) mediu 8,5%, contra 65% anunciados | Opcional |
| [Context Mode](https://github.com/mksglu/context-mode) (ELv2) | Parecido com o RTK | Fora, pela licença |
| [Token Optimizer](https://github.com/alexgreensh/token-optimizer) (não comercial) | Audita o que pesa no início da conversa | Fora, pela licença. A ideia é boa |
| [Claude-Mem](https://github.com/thedotmack/claude-mem) (Apache 2.0) | Memória com um segundo agente | Fora. Repete a nossa memória |

As porcentagens não se somam. Nenhuma vem ligada sem medir com e sem.

## O que testes de fora mostram

Um levantamento de testes de terceiros mostra que cortar tokens de um passo pode aumentar o total. O autor avisa que contribuiu com um dos projetos (RTK) e que parte dos testes foi paga por interessados.

| Ferramenta | Promessa | Resultado de terceiros (mediana do custo) |
|---|---|---|
| RTK | Até 90% da saída do terminal | 7% mais caro |
| Headroom | | 32% mais caro |
| Context Mode | | 52% mais caro |
| Caveman | | 8% mais barato |
| [CodeGraph](https://github.com/colbymchenry/codegraph) | 44% mais barato | 8% mais barato, com um teste só |
| claude-mem | 10 vezes menos, só na busca | Sem teste de terceiros |

## Memórias prontas que olhamos

| Projeto | O que tem de bom | Por que não usar pronto |
|---|---|---|
| [mem0](https://upstash.com/kb/mem0-explained) | Busca boa | Gasta IA a cada gravação e não troca o fato antigo |
| [claude-mem](https://github.com/thedotmack/claude-mem) | Grava sozinho e atende várias IAs | Usa uma segunda IA para anotar |
| [agentmemory](https://github.com/rohitg00/agentmemory) | Local, com busca por palavra e por sentido | No Windows pede instalação manual de um motor |
| [codex-agent-mem](https://github.com/MarceloCaporale/codex-agent-mem) | SQLite com busca por palavra, como o nosso | Não cobre aprovação nem validade |

Busca por sentido (vetores) só entra se a busca por palavra falhar em casos reais. No teste do próprio agentmemory, a versão só por palavra achou 86% e a completa 95%.

Fontes: [cache do Claude Code](https://code.claude.com/docs/en/prompt-caching), [levantamento de economia](https://cc.bruniaux.com/token-savings/).
