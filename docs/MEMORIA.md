# Memória, índice e economia de tokens

Decidido em 29/12/2026, depois do conselho com o Codex. Telas: T30, T52, T75, T76 e T53.

## Cinco camadas

| Camada | O que guarda | Onde | Usa IA para gravar? | Precisa de aprovação? |
|---|---|---|---|---|
| Regras | Objetivo e convenções | `AGENTS.md`, no Git | Não | Sim |
| Decisões | Uma decisão por arquivo | `.guara/decisoes/`, no Git | Uma vez, no fim da tarefa | Sim |
| Diário | Passos, comandos, testes, perguntas | SQLite, só no computador | Não | Não |
| Índice | Nomes de funções e tipos, com as linhas | SQLite, só no computador | Não | Não |
| Conversa | Texto completo | No próprio Claude ou Codex | Não | Não |

## Uma decisão

```markdown
---
chave: horario-unico
estado: vale            # vale, em-duvida ou vencida
escopo: db/, lib/horarios.ts
arquivos: db/schema.sql, lib/horarios.ts
commit: a41f9c2
aprovada_por: andre
---
A regra de não repetir horário fica no banco.
Motivo: travar só no código deixou passar dois pedidos juntos.
```

- A chave é única. A decisão nova substitui a antiga.
- Se um arquivo ligado muda, o estado vira `em-duvida` sozinho. A mudança é um sinal, não uma prova.
- O agente pode dizer se a decisão serve para a tarefa atual. Só uma pessoa muda o que vale para todos.
- Duas branches mudaram a mesma chave: o Guará pede uma escolha, mesmo que o Git junte sem conflito.
- Perfil Empresa e perfil Pessoal nunca dividem memória.

## Como chega na IA

1. O Guará monta um começo curto, de até 500 tokens: regras, decisões ligadas aos arquivos da tarefa e o plano. O número é um ponto de partida, para medir.
2. O resto a IA pede quando precisa: `guara memory search`, `guara memory get` e `guara context`.
3. A pessoa vê tudo antes, com o peso de cada item, e corta o que quiser (T76).

## Índice do código

- Primeira entrega: tree-sitter só para nomes, tipos e linhas, nas linguagens dos projetos de teste.
- Cada arquivo é guardado pela impressão digital do conteúdo. Cópias iguais dividem o mesmo índice, e cada worktree guarda só o que tem de diferente.
- Antes de entregar um trecho, o Guará confere a impressão digital. Se mudou, refaz.
- Depois: quem chama quem e o impacto de uma mudança. Antes de escrever o nosso, comparar com [Serena](https://github.com/oraios/serena), [CodeGraph](https://github.com/jotaseme/codegraph) e [code-review-graph](https://github.com/tirth8205/code-review-graph).

## Cache

O cache é do Claude e do Codex. O Guará não controla, só evita quebrar:

- o que quase não muda vai primeiro, o que muda sempre vai por último;
- não trocar modelo nem ferramentas no meio da tarefa;
- quem só lê usa uma cópia que já existe, porque no Claude Code o cache vale por pasta;
- mostrar na tela quanto veio do cache, sem prometer.

## Regra de economia

Nada vem ligado por padrão sem provar que ajuda. Uma economia só fica ligada se gastar menos **por tarefa aprovada**, sem piorar a qualidade nem dar mais trabalho para a pessoa.

O motivo: um levantamento de testes de terceiros mostra que cortar tokens de um passo pode aumentar o total. O autor avisa que contribuiu com um dos projetos (RTK) e que parte dos testes foi paga por interessados.

| Ferramenta | Promessa | Resultado de terceiros (mediana do custo) |
|---|---|---|
| RTK | Até 90% da saída do terminal | 7% mais caro |
| Headroom | | 32% mais caro |
| Context Mode | | 52% mais caro |
| Caveman | | 8% mais barato |
| CodeGraph | 44% mais barato | 8% mais barato, com um teste só |
| claude-mem | 10 vezes menos, só na busca | Sem teste de terceiros |

## O que olhamos e por que não copiamos inteiro

| Projeto | O que tem de bom | Por que não usar pronto |
|---|---|---|
| [mem0](https://upstash.com/kb/mem0-explained) | Busca boa | Gasta IA a cada gravação e não troca o fato antigo |
| [claude-mem](https://github.com/thedotmack/claude-mem) | Grava sozinho e atende várias IAs | Usa uma segunda IA para anotar |
| [agentmemory](https://github.com/rohitg00/agentmemory) | Local, com busca por palavra e por sentido | No Windows pede instalação manual de um motor |
| [codex-agent-mem](https://github.com/MarceloCaporale/codex-agent-mem) | SQLite com busca por palavra, como o nosso | Não cobre aprovação nem validade |

Busca por sentido (vetores) só entra se a busca por palavra falhar em casos reais. No teste do próprio agentmemory, a versão só por palavra achou 86% e a completa 95%.

Fontes: [cache do Claude Code](https://code.claude.com/docs/en/prompt-caching), [levantamento de economia](https://cc.bruniaux.com/token-savings/).
