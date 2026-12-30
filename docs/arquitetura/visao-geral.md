# Visão geral da arquitetura

Atualizada em 29/12/2026. As decisões já fechadas têm o motivo em [adr/](../adr/README.md). **Legenda:** ✅ decidido · 💡 sugestão · ❓ em aberto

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

A `guara-cli` fala com o mesmo motor. Os motivos estão nas ADRs [0007](../adr/0007-terminal-original-com-hooks.md) e [0008](../adr/0008-motor-em-processo-separado.md).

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

### Onde o código vai morar 💡

Nenhuma dessas pastas existe ainda. Cada uma nasce na tarefa que precisar dela, para não ter pasta vazia.

```
crates/
  guara-core/        esteiras, estados, limites e travas
  guara-agents/      terminal e hooks
  guara-git/         cópias, diff e merge
  guara-harness/     leitura da pasta .guara/
  guara-memory/      memória
  guara-store/       SQLite
  guara-engine/      o motor, sem janela, que junta as de cima
  guara-cli/         linha de comando
  guara-app/         a janela (Tauri)
ui/                  telas em Svelte
tests/fake-agent/    agente falso, para testar sem gastar plano
```

## 4. Como o motor funciona

Uma tarefa segue uma [esteira](esteiras.md). Estados de um passo:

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

O app usa o login que a pessoa já fez em cada ferramenta. Não lê nem guarda senhas ou tokens. Várias contas estão em [contas.md](contas.md).

## 6. A pasta `.guara/`

É o harness do projeto, versionado no Git, sem segredos. Só existe depois do aceite da pessoa. A [deste repositório](../../.guara/README.md) é o primeiro exemplo.

```
.guara/
  project.md        objetivo, público e restrições
  glossary.md       termos do projeto
  decisions/        uma decisão por arquivo
  contracts/        API entre front e back
  lessons/          erros que não devem se repetir
  team.toml         agentes, níveis de modelo e skills
  pipelines/        uma esteira por arquivo: passos, provas e limites
  guardrails.toml   modo, limites e o que pergunta antes
  skills/           skills do projeto, com versão travada
  mcp.toml          MCPs e permissões de cada um
  evals/            casos de teste e notas de referência
```

Memória e economia de tokens estão em [memoria.md](memoria.md).

## 7. O que fica no SQLite

Projetos, fluxos, passos, eventos, uso de tokens, preços, aprovações e resultados de evals. É local, fora do Git. O custo é sempre marcado como medido, estimado ou desconhecido.

## 8. Segurança

Ver [seguranca.md](seguranca.md).

## 9. Primeira fatia

Vem depois da [prova do terminal](../produto/mvp.md#antes-de-tudo-a-prova). Mostra que a arquitetura funciona, ainda sem janela:

```
guara run "adicionar filtro por data"
```

1. Claude planeja e divide em duas tarefas.
2. Claude e Codex executam ao mesmo tempo, em worktrees separados.
3. Os testes rodam. Se falharem, voltam até 3 vezes.
4. Um revisa o código do outro.
5. O terminal mostra custo por etapa e pede aprovação para juntar.
6. Se for fechado no meio, `guara resume` continua.

## 10. Decidido ✅

- Ao fechar a janela, o Guará vai para perto do relógio e os agentes continuam em um processo separado.
- Windows, Mac e Linux desde o MVP, com compilação e testes nos três em cada PR.
- Se o computador desligar, a execução é retomada depois.

## 11. Git, testes, CI e deploy

| Etapa | O que o Guará faz | Fase |
|---|---|---|
| Git | Cria branch, commit e PR usando o login do `gh`. Criar repositório vem depois | MVP |
| Testes | Detecta os que existem, cria os que faltam e roda antes de cada junção | MVP |
| CI | Gera o workflow do GitHub Actions com testes e evals | Em seguida |
| CI quebrado | Mostra o erro e manda um agente corrigir | Segunda fase |
| Deploy | Conecta a Vercel e o Neon, confere variáveis e publica com aprovação | Segunda fase |
| Volta | Retorna à versão anterior com um clique | Segunda fase |

## 12. Limite da assinatura ✅

| App | O que faz quando o limite chega |
|---|---|
| Orca | Continua a sessão em outro agente com um clique |
| Octo | Mostra as janelas de uso e quanto falta para voltar |
| Conductor | Mostra uso, horário de volta e aviso perto do limite |
| Claude Code | Espera e continua sozinho, só na sessão interativa. O Guará precisa fazer isso por conta própria |
| Maestri | Não encontrei |

No Guará:

1. **Antes:** se o uso já estiver alto, avisa antes de começar.
2. **Perto do limite:** não inicia passo novo. O agente fecha o que está fazendo e grava o resumo.
3. **No limite:** mostra o horário de volta e três botões: esperar, passar para outra IA ou usar chave de API.
4. **Sem resposta:** espera e continua sozinho.
5. **Depois do MVP, a pessoa pode mudar o padrão** para "passar para outra IA".

Nunca troca de IA escondido, nunca gasta crédito extra sem aprovação e não alterna entre várias contas da mesma pessoa para contornar limite.

## 13. Conflito entre agentes ✅

1. O plano mostra quais arquivos cada tarefa deve tocar. Se duas baterem, rodam em sequência.
2. Se houver conflito, um agente resolve, sabendo o objetivo das duas tarefas.
3. Os testes rodam de novo, sempre. Eles também pegam o conflito que o Git não vê.
4. Passou: a pessoa vê o que foi resolvido e aprova. Falhou: ela decide, com as duas versões lado a lado.
5. A qualquer momento, dá para resolver na mão ou cancelar.

## 14. Mudança de plano durante a execução ✅

O agente não adivinha. Ele para, pergunta e continua quando recebe a resposta.

| O que mudou | Quem decide |
|---|---|
| Detalhe da própria tarefa | O agente, com registro |
| Dúvida sobre outra tarefa, sem mudar o plano | O planejador |
| Objetivo, contrato, custo, tarefa nova ou cancelada | A pessoa |

Um modo mais autônomo pode dar mais espaço ao planejador, mas nunca acima do teto de gasto.

## 15. Tecnologias

| Camada | Escolha |
|---|---|
| App desktop | Tauri 2 |
| Núcleo | Rust com Tokio |
| Banco local | SQLite com SQLx |
| Interface | Svelte 5 com TypeScript |
| Canvas | Svelte Flow |
| Terminal | xterm.js na tela e `portable-pty` no Rust |
| Agentes | Programa original no terminal, com hooks. Outras IAs pelo OpenCode, depois |
| Git | Git instalado na máquina, com worktrees |
| Segredos | Cofre do sistema (`keyring`) |
| Observabilidade | `tracing` e OpenTelemetry |

**Por que não GPUI (Rust puro):** ainda muda antes da versão 1.0, e canvas, terminal e vidro sairiam quase do zero. O núcleo fica separado, então trocar a interface depois é possível.

## 16. Atualizações do app

- Cada versão marcada no GitHub gera os instaladores e aparece como atualização no app.
- A atualização é assinada. A chave precisa de cópia segura: sem ela, quem já instalou não recebe versões novas.
- Canais: estável e beta.
- Nunca atualiza com agente rodando.
- A biblioteca de skills fica em outro repositório e atualiza sem precisar de nova versão do app.
- **Windows:** sem certificado aparece aviso ao instalar. O serviço da Microsoft não atende o Brasil; tentar a SignPath Foundation, gratuita para open source.
