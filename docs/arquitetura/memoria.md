# Memória, índice e economia de tokens

Decidido em 29/12/2026, depois do conselho com o Codex. Telas: T30, T52, T75, T76 e T53. No MVP entram as regras, as decisões, o diário e a busca por palavra.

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

- Fica fora do MVP. Antes de escrever o nosso, testar o [CodeGraph](https://github.com/colbymchenry/codegraph), que se atualiza sozinho a cada arquivo salvo.
- Se fizermos o nosso: tree-sitter só para nomes, tipos e linhas, nas linguagens dos projetos de teste.
- Cada arquivo é guardado pela impressão digital do conteúdo. Cópias iguais dividem o mesmo índice, e cada worktree guarda só o que tem de diferente.
- Antes de entregar um trecho, o Guará confere a impressão digital. Se mudou, refaz.
- Depois: quem chama quem e o impacto de uma mudança. Comparar também com [Serena](https://github.com/oraios/serena) e [code-review-graph](https://github.com/tirth8205/code-review-graph).

## Regras da memória

| | Curta | Longa |
|---|---|---|
| Onde | SQLite no computador | Pasta `.guara/` no Git |
| Quem vê | Só a pessoa | Toda a equipe |
| Guarda | Sessões, resumos de entrega, arquivos já lidos, índice do código | Decisões, contratos, termos, lições e padrões |
| Dura | Dias, com limpeza automática | Enquanto o projeto existir |
| Se apagar | Recria sozinha | Recupera pelo Git |

**Regra principal: memória pequena e sob demanda.** Um estudo com quatro agentes viu que arquivos de contexto aumentam o custo e quase não mudam o acerto. Por isso o agente recebe só o objetivo e uma lista curta do que existe, e abre o resto quando precisa.

**Entrega entre agentes:** resumo curto com o que foi feito, o que foi decidido, arquivos alterados e o que falta. A conversa inteira não é repassada.

Vem embutida no app. A pessoa não instala nada a mais. Inspirada no ai-memory (Fabio Akita, MIT) e no histórico do Orca, com código nosso. Se algum trecho deles for aproveitado, o crédito e a licença vão junto.

### Caminho de uma memória

```
Tarefa termina -> filtra segredos -> resumo da entrega -> memória curta
                                                             |
                              proposta de decisão ou lição <-+
                                          |
                                    você aprova
                                          v
                               .guara/ -> Git -> equipe
```

1. O arquivo em Markdown é a fonte. O SQLite é só um índice e pode ser recriado.
2. Segredos são filtrados antes de gravar, não depois.
3. O modo padrão não gasta IA: o resumo usa o que o agente já entregou no fim da tarefa.
4. Nada entra na memória da equipe sem aprovação.
5. Cada item registra quando foi criado, por quem e de qual tarefa veio.
6. Decisão antiga não é apagada: a nova aponta para a que substituiu.
7. O agente recebe uma lista curta e busca o resto com `guara memory search`.
8. Texto da memória é dado, não ordem. Uma lição não pode liberar permissão.

### Quanto guardar ✅

| O quê | Onde | Por quanto tempo |
|---|---|---|
| Conversa completa | Onde o agente já grava. O Guará só aponta para ela | O prazo do agente. No Claude Code, 30 dias por padrão |
| Eventos, custos e resumos | SQLite, só no computador | Ajustável pela pessoa |
| Decisões e lições aprovadas | `.guara/`, no Git | Enquanto o projeto existir |

### Em fases

| Fase | O que entra |
|---|---|
| Primeira | Resumo de entrega, decisões, lições, filtro de segredos e busca por texto |
| Segunda | Perder relevância com o tempo, juntar itens repetidos, resumo com IA opcional |
| Depois | Busca por significado, importar do ai-memory e do Mem0 |

**Como saber se ajuda:** a mesma tarefa com e sem memória, comparando acerto e custo. Se não melhorar, a memória fica menor.

### Equipe no mesmo repositório

- Um arquivo por decisão e por lição, para duas pessoas não brigarem pelo mesmo arquivo.
- Memória nova entra pelo PR, como código. A equipe revisa.
- Não precisa de servidor: o Git já sincroniza.
- Segredo e conversa nunca vão para a memória longa.

## Economia de tokens

Nada vem ligado por padrão sem provar que ajuda. Uma economia só fica ligada se gastar menos **por tarefa aprovada**, sem piorar a qualidade nem dar mais trabalho para a pessoa.

Em ordem de confiança:

| Técnica | O que faz | Evidência |
|---|---|---|
| Não chamar IA | Teste, lint, Git e "onde está essa função?" rodam direto | Custo zero |
| Proteger o cache | Modelo e ferramentas fixos do começo ao fim da sessão | Documentado pela Anthropic |
| Tarefa pequena e clara | Menos arquivos lidos e menos voltas | Documentado pela Anthropic |
| Modelo por tarefa | Começa no nível indicado e sobe só se falhar | Preço por modelo |
| Resumo em vez de conversa | O próximo agente começa leve | A medir |
| Índice do código | Acha o trecho certo sem ler vários arquivos | Melhora o acerto; custo por tentativa parecido |
| Cortar saída de comandos | Mostra só o erro do teste | A medir. Ferramenta parecida não economizou em teste externo |

**Cache e worktrees:** o cache do Claude Code depende da pasta. Três agentes em três worktrees não aproveitam o cache um do outro. Consequências:

- Paralelo é mais rápido, mas não é mais barato. O app mostra isso antes de rodar.
- Tarefas ligadas ficam no mesmo agente, em sequência.
- Pastas de worktree são reaproveitadas, em vez de criar um caminho novo por tarefa.
- Trocar de modelo exige sessão nova com resumo, nunca no meio da conversa.

**Modelo por tarefa**

| Tarefa | Claude | Codex | Se falhar 2 vezes |
|---|---|---|---|
| Classificar, resumir | Haiku 5.5 | GPT-6 Luna | Nível padrão |
| Código com escopo claro | Sonnet 5.6 | GPT-6.2 Sol | Nível forte |
| Plano, arquitetura, bug difícil, segurança | Opus 5.6 | GPT-6.2 Sol, esforço alto | Pergunta à pessoa |

São 3 tentativas: as duas primeiras no mesmo nível, e a terceira no nível de cima, em conversa nova que leva só o erro.

**Como medir:** custo por tarefa aprovada, com e sem cada recurso, nas mesmas tarefas. Não contar "tokens economizados" pela própria ferramenta.

### Cache

O cache é do Claude e do Codex. O Guará não controla, só evita quebrar:

- o que quase não muda vai primeiro, o que muda sempre vai por último;
- não trocar modelo nem ferramentas no meio da tarefa;
- quem só lê usa uma cópia que já existe, porque no Claude Code o cache vale por pasta;
- mostrar na tela quanto veio do cache, sem prometer.

As ferramentas de fora que olhamos estão em [pesquisa/economia-de-tokens.md](../pesquisa/economia-de-tokens.md).
