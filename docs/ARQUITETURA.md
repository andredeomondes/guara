# Guará: arquitetura

Proposta para discussão, 24/12/2026. Atualizada em 29/12/2026 com o terminal original, o motor separado e as esteiras. As decisões já fechadas têm o motivo em [adr/](adr/README.md). **Legenda:** ✅ decidido · 💡 sugestão · ❓ em aberto

## 1. Princípios

- ✅ Tudo roda no computador da pessoa. Sem servidor nosso e sem conta Guará.
- 💡 O código decide o fluxo. A IA só trabalha dentro de cada passo.
- 💡 Tudo que acontece vira um evento gravado. Tela, custo, histórico e retomada saem dele.
- 💡 O motor não conhece a interface. A mesma base serve ao app e à linha de comando.

## 2. Visão geral

```
+--------------------------------------------------+
|  Janela: guara-app (Tauri 2 + Svelte 5)          |
|  pode fechar, travar ou atualizar                |
+-----------------------+--------------------------+
        pedidos   |     ^  eventos ao vivo
                  v     |
+--------------------------------------------------+
|  Motor: processo sem janela                      |
|  guara-core: esteiras, estados, limites, travas  |
+-----+-----------+-----------+-----------+--------+
      v           v           v           v
 guara-agents  guara-git  guara-harness guara-store
 terminal      cópias     .guara/       SQLite
 e hooks       diff/merge esteiras      eventos
      |                                 guara-memory
      v
 Claude Code e Codex originais, um terminal por tarefa
```

A `guara-cli` fala com o mesmo motor. Os motivos estão nas ADRs [0007](adr/0007-terminal-original-com-hooks.md) e [0008](adr/0008-motor-em-processo-separado.md).

## 3. Partes do código

| Parte | Responsabilidade | Não faz |
|---|---|---|
| `guara-core` | Esteiras, estados, voltas, limites, travas e fila | Não chama IA nem Git diretamente |
| `guara-agents` | Abre o Claude Code e o Codex no terminal e recebe os hooks | Não decide o próximo passo |
| `guara-git` | Worktrees, diff, merge, conflitos | Não apaga trabalho sem aprovação |
| `guara-harness` | Lê e valida a pasta `.guara/` e as skills | Não executa nada |
| `guara-memory` | Memória própria: filtra segredos, grava, busca e entrega o resumo | Não chama IA no modo padrão |
| `guara-store` | Grava eventos e calcula custo | Não guarda segredos |
| `guara-cli` | Usa o motor pelo terminal | Não tem regra própria |
| `guara-app` | Janela, avisos, atualização | Não tem regra própria |

## 4. Como o motor funciona

Uma tarefa segue uma [esteira](ESTEIRAS.md). Estados de um passo:

```
Pendente -> Pronto -> Rodando -> Concluído
                        |  ^
                        v  |
                  Precisa de você

Rodando -> Falhou -> volta ao responsável, até o limite
Rodando -> Pausado | Cancelado | Teto atingido
```

1. Um passo fica **Pronto** quando tudo de que ele depende terminou.
2. O motor roda até 3 passos prontos ao mesmo tempo.
3. Cada agente que escreve recebe um worktree próprio.
4. Testes e comandos rodam como processos comuns, sem IA.
5. Uma linha de volta conta as tentativas. No limite, chama a pessoa.
6. As junções entram uma por vez, com testes depois de cada uma.

## 5. Agentes

💡 Um contrato único no Rust, com um adaptador para cada IA:

```rust
trait Agent {
    async fn start(&self, task: Task, dir: &Path) -> Result<Session>;
    async fn send(&self, session: &Session, message: &str) -> Result<()>;
    async fn cancel(&self, session: &Session) -> Result<()>;
    fn events(&self, session: &Session) -> EventStream;
}
```

| Uso | Conexão | Motivo |
|---|---|---|
| Tarefa, Claude Code | Programa original no terminal, com hooks | A pessoa vê e digita |
| Tarefa, Codex | Programa original no terminal, com hooks | Igual |
| Revisão | `claude -p` ou `codex exec`, sem tela | Ninguém digita, e o resultado volta em dados |
| Outras IAs, depois | OpenCode | Um programa só dá acesso a vários provedores |

**O que cada aviso faz**

| Aviso do programa | O que o motor faz |
|---|---|
| Vai usar uma ferramenta | Confere o modo e as travas. Libera ou barra, com o motivo |
| Pediu permissão | Mostra em "Precisa de você" |
| Terminou | Roda os testes. Se falharem, manda continuar até o limite |
| Falhou ou parou de responder | Mostra o caso na tela Agora |

**Custo:** o Claude Code informa uma estimativa e o uso do plano pela linha de status. ❓ No Codex, falta conferir.

O ACP saiu do plano por enquanto. Volta se o OpenCode não bastar.

O app usa o login que a pessoa já fez em cada ferramenta. Não lê nem guarda senhas ou tokens.

## 6. Memória

| | Curta | Longa |
|---|---|---|
| Onde | SQLite no computador | Pasta `.guara/` no Git |
| Quem vê | Só a pessoa | Toda a equipe |
| Guarda | Sessões, resumos de entrega, arquivos já lidos, índice do código | Decisões, contratos, termos, lições e padrões |
| Dura | Dias, com limpeza automática | Enquanto o projeto existir |
| Se apagar | Recria sozinha | Recupera pelo Git |

```
.guara/
  projeto.md        objetivo, público e restrições
  glossario.md      termos do projeto
  decisoes/         uma decisão por arquivo
  contratos/        API entre front e back
  licoes/           erros que não devem se repetir
  time.toml         agentes, modelos e skills
  esteiras/         uma esteira por arquivo
  guardrails.toml   permissões e tetos
  evals/            casos e notas de referência
```

**Equipe no mesmo repositório**

- Um arquivo por decisão e por lição, para duas pessoas não brigarem pelo mesmo arquivo.
- Memória nova entra pelo PR, como código. A equipe revisa.
- Não precisa de servidor: o Git já sincroniza.
- Segredo e conversa nunca vão para a memória longa.

**Regra principal: memória pequena e sob demanda.** Um estudo com quatro agentes viu que arquivos de contexto aumentam o custo e quase não mudam o acerto. Por isso o agente recebe só o objetivo e uma lista curta do que existe, e abre o resto quando precisa.

**Entrega entre agentes:** resumo curto com o que foi feito, o que foi decidido, arquivos alterados e o que falta. A conversa inteira não é repassada.

### Memória própria do Guará ✅

Vem embutida no app. A pessoa não instala nada a mais. Inspirada no ai-memory (Fabio Akita, MIT) e no histórico do Orca, com código nosso. Se algum trecho deles for aproveitado, o crédito e a licença vão junto.

**Caminho de uma memória**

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

**Quanto guardar** ✅

| O quê | Onde | Por quanto tempo |
|---|---|---|
| Conversa completa | Onde o agente já grava. O Guará só aponta para ela | O prazo do agente. No Claude Code, 30 dias por padrão |
| Eventos, custos e resumos | SQLite, só no computador | Ajustável pela pessoa |
| Decisões e lições aprovadas | `.guara/`, no Git | Enquanto o projeto existir |

**Em fases**

| Fase | O que entra |
|---|---|
| Primeira | Resumo de entrega, decisões, lições, filtro de segredos e busca por texto |
| Segunda | Perder relevância com o tempo, juntar itens repetidos, resumo com IA opcional |
| Depois | Busca por significado, importar do ai-memory e do Mem0 |

**Como saber se ajuda:** a mesma tarefa com e sem memória, comparando acerto e custo. Se não melhorar, a memória fica menor.

## 6.1 Economia de tokens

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

**Ferramentas de fora**, conferidas em 29/12/2026 na página de cada projeto:

| Ferramenta | O que faz | Decisão |
|---|---|---|
| [CodeGraph](https://github.com/colbymchenry/codegraph) (MIT) | Mapa do código, atualizado a cada arquivo salvo. O autor mediu 44% menos custo, mas ocupa mais contexto em conversa longa | Testar primeiro, antes de fazer o nosso índice |
| [Graphify](https://github.com/safishamsi/graphify) (Apache 2.0) | Mapa de código e documentos | Só em projeto com muito documento |
| [RTK](https://github.com/rtk-ai/rtk) (Apache 2.0 e BUSL) | Encurta a saída dos comandos. Isso não é o mesmo que cortar a conta | Testar depois |
| [Caveman](https://github.com/JuliusBrussee/caveman) (Apache 2.0) | Respostas curtas. A [JetBrains](https://blog.jetbrains.com/ai/2026/07/speak-to-ai-agents-like-cavemen-tosave-tokens/) mediu 8,5%, contra 65% anunciados | Opcional |
| [Context Mode](https://github.com/mksglu/context-mode) (ELv2) | Parecido com o RTK | Fora, pela licença |
| [Token Optimizer](https://github.com/alexgreensh/token-optimizer) (não comercial) | Audita o que pesa no início da conversa | Fora, pela licença. A ideia é boa |
| [Claude-Mem](https://github.com/thedotmack/claude-mem) (Apache 2.0) | Memória com um segundo agente | Fora. Repete a nossa memória |

As porcentagens não se somam. Nenhuma vem ligada sem medir com e sem.

**Como medir:** custo por tarefa aprovada, com e sem cada recurso, nas mesmas tarefas. Não contar "tokens economizados" pela própria ferramenta.

**Índice, segunda fase:** tree-sitter para funções e chamadas, e busca de texto do SQLite. Sem embeddings no início. Atualiza só o arquivo que mudou.

## 7. O que fica no SQLite

Projetos, fluxos, passos, eventos, uso de tokens, preços, aprovações e resultados de evals. É local, fora do Git. O custo é sempre marcado como medido, estimado ou desconhecido.

## 8. Segurança

- Repositório novo abre em modo restrito: nenhum script, MCP ou skill dele roda antes da aprovação.
- O agente pode editar e testar no próprio worktree.
- Merge, deploy, acesso a segredos, sair da cópia e gasto acima do teto pedem aprovação em qualquer modo ([ADR 0010](adr/0010-travas-que-nenhum-modo-remove.md)).
- Só a janela e a linha de comando da própria pessoa falam com o motor.
- Segredos ficam no cofre do sistema e são mascarados nos registros.
- Worktree separa arquivos, mas não é uma barreira de segurança. O limite real vem das permissões e do sandbox de cada agente.

## 9. Primeira fatia

Vem depois da [prova do terminal](specs/mvp.md#antes-de-tudo-a-prova). Mostra que a arquitetura funciona, ainda sem janela:

```
guara run "adicionar filtro por data"
```

1. Claude planeja e divide em duas tarefas.
2. Claude e Codex executam ao mesmo tempo, em worktrees separados.
3. Os testes rodam. Se falharem, voltam até 3 vezes.
4. Um revisa o código do outro.
5. O terminal mostra custo por etapa e pede aprovação para juntar.
6. Se for fechado no meio, `guara resume` continua.

## 10. Skills para construir o Guará

| Momento | Skill | Origem |
|---|---|---|
| Uma vez por repositório | `setup-matt-pocock-skills` | Matt Pocock |
| Fechar a arquitetura | `grill-with-docs` | Matt Pocock |
| Escrever e dividir | `to-spec`, `to-tickets` | Matt Pocock |
| Construir | `implement`, `tdd` | Matt Pocock |
| Rust | `rust-best-practices` | Apollo GraphQL |
| Svelte | `svelte-code-writer`, `svelte-core-bestpractices` | Equipe do Svelte |
| Visual | `impeccable` | Paul Bakaus |
| Revisar | `code-review` | Matt Pocock |

Não encontrei uma skill oficial do Tauri. Para ele, usar a documentação.

## 11. Decidido ✅

- Ao fechar a janela, o Guará vai para perto do relógio e os agentes continuam em um processo separado.
- Windows, Mac e Linux desde o MVP, com compilação e testes nos três em cada PR.
- Se o computador desligar, a execução é retomada depois.

## 12. Git, testes, CI e deploy

| Etapa | O que o Guará faz | Fase |
|---|---|---|
| Git | Cria repositório, branch, commit e PR usando o login do `gh` | Primeira |
| Testes | Detecta os que existem, cria os que faltam e roda antes de cada junção | Primeira |
| CI | Gera o workflow do GitHub Actions com testes e evals | Em seguida ao MVP |
| CI quebrado | Mostra o erro e manda um agente corrigir | Segunda |
| Deploy | Conecta a Vercel e o Neon, confere variáveis e publica com aprovação | Segunda |
| Volta | Retorna à versão anterior com um clique | Segunda |

## 13. Limite da assinatura 💡

| App | O que faz quando o limite chega |
|---|---|
| Orca | Continua a sessão em outro agente com um clique |
| Octo | Mostra as janelas de uso e quanto falta para voltar |
| Conductor | Mostra uso, horário de volta e aviso perto do limite |
| Claude Code | Espera e continua sozinho, só na sessão interativa. O Guará precisa fazer isso por conta própria |
| Maestri | Não encontrei |

Proposta para o Guará:

1. **Antes:** se o uso já estiver alto, avisa antes de começar.
2. **Perto do limite:** não inicia passo novo. O agente fecha o que está fazendo e grava o resumo.
3. **No limite:** mostra o horário de volta e três botões: esperar, passar para outra IA ou usar chave de API.
4. **Sem resposta:** espera e continua sozinho.
5. **A pessoa pode mudar o padrão** para "passar para outra IA".

Nunca troca de IA escondido, nunca gasta crédito extra sem aprovação e não alterna entre várias contas da mesma pessoa para contornar limite.

## 14. Conflito entre agentes ✅

1. O plano mostra quais arquivos cada tarefa deve tocar. Se duas baterem, rodam em sequência.
2. Se houver conflito, um agente resolve, sabendo o objetivo das duas tarefas.
3. Os testes rodam de novo, sempre. Eles também pegam o conflito que o Git não vê.
4. Passou: a pessoa vê o que foi resolvido e aprova. Falhou: ela decide, com as duas versões lado a lado.
5. A qualquer momento, dá para resolver na mão ou cancelar.

## 15. Mudança de plano durante a execução ✅

O agente não adivinha. Ele para, pergunta e continua quando recebe a resposta.

| O que mudou | Quem decide |
|---|---|
| Detalhe da própria tarefa | O agente, com registro |
| Dúvida sobre outra tarefa, sem mudar o plano | O planejador |
| Objetivo, contrato, custo, tarefa nova ou cancelada | A pessoa |

Um modo mais autônomo pode dar mais espaço ao planejador, mas nunca acima do teto de gasto.

## 16. Para confirmar ❓

1. O comportamento no limite da assinatura, da seção 13.
