# Guará: IDE de engenharia de IA

> A IDE que já vem com o harness: você diz o que quer criar, ela monta o time de agentes, as skills, os MCPs, os testes e as proteções, e explica por quê.

Documento vivo. Última atualização: 29/12/2026.

**Legenda:** ✅ decidido pelo André · 💡 sugestão, ainda não aprovada · ❓ em aberto

---

## 1. Visão

- ✅ Aplicativo em Rust que reúne orquestração de agentes, skills, MCPs e custos.
- ✅ O diferencial é ajudar a pessoa a criar coisas com IA: LLM, RAG, agentes, evals e observabilidade.
- ✅ O harness já vem pronto e cresce conforme o projeto.
- ✅ A IDE recomenda o que usar.
- 💡 Toda recomendação mostra o motivo e o custo.
- ✅ Público: dev que já programa e também iniciante.
- ✅ O padrão vem pronto, e tudo pode ser personalizado.

**Resultado para a pessoa** ✅

- Começa um projeto sem configurar tudo do zero.
- Usa várias IAs ao mesmo tempo, sem perder o fio da meada.
- Vê se o custo e a qualidade do que está criando estão bons, de forma visual.

**Referências:** Orca, Maestri e Octo.

## 2. Harness

💡 Uma pasta dentro do projeto, versionada no Git:

```
.guara/
  projeto.md        objetivo, restrições e decisões
  time.toml         agentes, níveis de modelo e skills
  esteiras/         uma esteira por arquivo: passos, provas e limites
  guardrails.toml   permissões, segredos e tetos de gasto
  skills/           skills do projeto, com versão travada
  mcp.toml          MCPs e permissões de cada um
  evals/            casos de teste e resultados de referência
```

💡 Cada base pronta já traz o seu harness. Em projeto existente, só o harness é instalado.

## 3. Jornada

1. ✅ A pessoa começa do zero, escolhe uma base pronta ou abre uma pasta existente.
2. 💡 A IDE detecta linguagens, frameworks, testes, CI e deploy existentes.
3. ✅ Ajuda a planejar: entrevista, especificação e tarefas.
4. ✅ Recomenda time, skills e MCPs.
5. ✅ Mostra o fluxo desenhado no canvas, e a pessoa ajusta.
6. 💡 A pessoa aprova o plano e o custo estimado.
7. ✅ Os agentes executam em paralelo, com testes e revisão.
8. 💡 Os evals e a segurança liberam ou bloqueiam o PR.
9. ✅ CI/CD, deploy e observabilidade ficam visíveis no mesmo lugar.

## 4. Formas de começar

| Entrada | Para quem | O que a IDE faz |
|---|---|---|
| ✅ Do zero | Tem só a ideia | Entrevista, arquitetura e estrutura inicial |
| ✅ De uma base pronta | Quer sair com algo funcionando | Copia a base, e a pessoa troca dados, regras e visual |
| 💡 De um projeto existente | Já tem código | Detecta a tecnologia e acrescenta só o que falta |

### Bases prontas 💡

| Base | Exemplo de produto | Já vem com |
|---|---|---|
| Chat com documentos (RAG) | Suporte, busca interna | Indexação, busca híbrida, reranking, citação |
| Agente com ferramentas | Assistente que cria pedidos | Tool use, permissões, aprovação humana |
| Servidor MCP | Dados da empresa dentro do Claude | Ferramentas, autorização, testes |
| Extração de dados | Notas fiscais e contratos em JSON | Schema, validação, processamento em lote |
| Automação com IA | Triagem de e-mails ou chamados | Workflow durável, fila, retry |
| SaaS com IA | Produto com login e cobrança | Contas, limite por usuário, custo por cliente |

Toda base precisa ter:

- Aplicação que roda no primeiro comando.
- Especificação, harness e fluxo no canvas.
- Evals iniciais, que a pessoa troca pelos casos dela.
- Tracing, limites de uso, CI/CD e proteções básicas.
- Lista do que trocar antes de ir para produção.

A base é copiada para o repositório da pessoa. O código é dela, sem dependência da IDE para rodar.

## 5. Engenharia de IA dentro da IDE

✅ Os sete temas do roadmap viram funções do produto. A pessoa aprende enquanto cria.

| Tema | O que a IDE oferece 💡 |
|---|---|
| **1. Fundamentos** | Contador de tokens e custo, laboratório de prompts, comparação de modelos, schema de saída validado |
| **2. RAG** | Comparação de chunking, busca vetorial, BM25 e híbrida lado a lado, reranking, citações |
| **3. Agentes** | Canvas, tool use, MCP, workflows, aprovação humana |
| **4. Evals** | Criador de golden set, métricas de busca, rubricas, juiz calibrado com notas humanas, evals no CI |
| **5. Custo e latência** | Modelo por etapa, cache, streaming, lote, comparação antes e depois |
| **6. Segurança** | Ataques simulados, permissões de ferramentas, guardrails, mascaramento de dados pessoais |
| **7. Produção** | Tracing, limites por usuário, fallback, retries, filas |

### Conselheiro técnico 💡

Antes de adicionar complexidade, a IDE confere se ela é necessária:

- **Prompt, RAG ou fine-tuning?** Nesta ordem. Fine-tuning só com volume e evals que justifiquem.
- **Precisa de RAG?** Se os documentos cabem no contexto com custo aceitável, talvez não.
- **Workflow ou agente?** Passos conhecidos pedem workflow.
- **Um agente ou vários?** Vários só quando o trabalho é paralelizável.
- **Banco vetorial dedicado?** Começar com Postgres e pgvector.
- **A resposta ficou ruim?** Ver primeiro se a busca trouxe o trecho certo, depois mexer no prompt.

### Etapas do produto 💡

Os projetos práticos do roadmap são etapas do mesmo produto. Cada uma só libera a próxima com evidência:

| Etapa | Resultado | Libera quando |
|---|---|---|
| 1. Funciona | RAG que responde com fonte | As respostas citam o trecho usado |
| 2. É medido | 30 a 50 perguntas reais e evals no CI | Há uma nota de referência |
| 3. Age | Ferramentas ou servidor MCP | Ações perigosas pedem aprovação |
| 4. É eficiente | Custo e latência reduzidos | Os evals não pioraram |
| 5. É seguro | Ataques simulados e corrigidos | Os ataques conhecidos falham |
| 6. Está no ar | Tracing, limites, fallback e fila | Há alerta e rollback |

A pessoa pode pular uma etapa, mas a IDE mostra o risco.

### Do pedido ao pull request 💡

1. **Contexto:** tarefa clara, código parecido e comportamento esperado.
2. **Implementação:** plano, mudanças pequenas e revisão de cada uma.
3. **Revisão:** busca pelo caso que faltou, com um teste para o erro não voltar.

## 6. Agentes

✅ Claude Code e Codex, sozinhos ou em modo híbrido.

| Agente | Trabalho | Escreve código? | Nível 💡 |
|---|---|---|---|
| Planejador | Entrevista, especificação, arquitetura | Não | Forte |
| Distribuidor | Divide em tarefas com dependências | Não | Padrão |
| Frontend | Interface, estado, acessibilidade | Sim | Padrão |
| Backend | API, regras, banco, filas | Sim | Padrão |
| Engenheiro de IA | Prompts, RAG, ferramentas, evals | Sim | Forte |
| Otimizador de front | Mede e melhora carregamento e renderização | Sim | Padrão |
| Otimizador de back | Mede e melhora consultas, cache e latência | Sim | Padrão |
| Segurança | Procura falhas e segredos expostos | Não | Forte |
| Revisor | Confere o código contra a especificação e os padrões | Não | Forte |
| DevOps | CI/CD, deploy e rollback | Sim | Padrão |

- 💡 A IDE ativa só os agentes que a tarefa pede.
- 💡 Quem escreve não revisa. No híbrido, Claude revisa Codex e vice-versa.
- 💡 O otimizador mede antes e depois. Sem ganho medido, a mudança não entra.
- 💡 Segurança aponta o problema, e o agente responsável corrige.

## 7. Execução em paralelo

✅ Agentes especializados trabalham ao mesmo tempo.

```
Planejador -> contrato da API -> [você aprova]
                                      |
                 +--------------------+--------------------+
                 v                    v                    v
             Frontend              Backend          Engenheiro de IA
                 |                    |                    |
               testes               testes               evals
                 +--------------------+--------------------+
                                      v
                                 integração
                                      |
                     +----------------+----------------+
                     v                v                v
                  Revisor         Segurança       Desempenho
                     +----------------+----------------+
                                      v
                       falhou? volta ao responsável
                                      v
                             [você aprova] -> PR
```

💡 Regras:

- O contrato da API é fechado antes, para front e back não divergirem.
- Cada agente que escreve usa um worktree próprio.
- Tarefas que mexem nos mesmos arquivos rodam em sequência.
- Os que só leem (revisor, segurança, medição) rodam juntos sobre o mesmo commit.
- As integrações entram uma por vez, e os testes rodam de novo em cada uma.
- Há limite de agentes simultâneos e teto de gasto por execução.

## 8. Canvas e fluxo

- ✅ A pessoa desenha o time e o fluxo, como no Maestri.
- 💡 O desenho é o programa: blocos e linhas viram o grafo que roda.
- 💡 Blocos: agente, teste, eval, conselho, aprovação humana, deploy e nota.
- 💡 Todo loop tem limite de voltas, teto de gasto e parada em erro repetido.
- 💡 O grafo roda em código Rust. A IA planeja e revisa, mas não controla o fluxo.
- ✅ Todo projeto começa com um grafo padrão, que a pessoa ajusta, ou desenha o seu.
- ✅ Quadro de tarefas opcional: mover um cartão para "fazer" entrega a tarefa ao time.

## 9. Conselho

- ✅ As IAs conectadas debatem ideia, segurança ou arquitetura quando a pessoa ativa a opção.
- 💡 De 2 a 4 participantes, com o custo mostrado antes.
- 💡 Respostas independentes, uma rodada de crítica, resumo das divergências, decisão da pessoa.
- 💡 A decisão fica registrada no projeto.

## 10. Biblioteca de skills

✅ Skills próprias da IDE, skills recomendadas e ajuda para criar novas.

| Categoria | Cobertura |
|---|---|
| Planejamento | Entrevista, especificação, divisão em tarefas |
| Frontend | Componentes, estado, formulários, acessibilidade, design system |
| Otimização de front | Tamanho do bundle, imagens, renderização, Core Web Vitals |
| Backend | API, autenticação, banco, migrações, filas, erros |
| Otimização de back | Consultas lentas, índices, cache, concorrência, carga |
| IA | Prompts, RAG, ferramentas, agentes, evals, custo e latência |
| Segurança | Dependências, segredos, autorização, injeção de prompt |
| Entrega | CI/CD, deploy, rollback, observabilidade |
| Por tecnologia | React, Next.js, Node, Python, Rust, Postgres e outras |

- ✅ Base de planejamento e execução: skills do Matt Pocock (`grill-with-docs`, `to-spec`, `to-tickets`, `tdd`, `diagnosing-bugs`, `code-review`).
- 💡 Cada skill tem origem, licença, versão travada e evals próprios.
- 💡 Poucas por agente, com aviso quando uma não é usada.
- ✅ Recomendadas pela linguagem, stack e objetivo do projeto. Cada agente recebe as da sua especialidade.
- 💡 Primeira seleção feita; falta ler e testar cada uma.

### Skills recomendadas por agente 💡

Pesquisa de 24/12/2026, pelas páginas dos projetos. O conteúdo de cada skill ainda precisa ser lido antes de entrar na IDE.

| Agente | Skills | Origem | Licença | Quando entra |
|---|---|---|---|---|
| Planejador | grill-with-docs, to-spec | Matt Pocock | MIT | Sempre |
| Revisor do plano | Princípio do goldfish: lê só a especificação, sem o histórico | Google (EGM) | Apache 2.0 | Projeto grande |
| Distribuidor | to-tickets | Matt Pocock | MIT | Sempre |
| Frontend | impeccable, vercel-react-best-practices | Paul Bakaus, Vercel | Apache 2.0, MIT | A da Vercel só com React ou Next.js |
| Otimizador de front | core-web-vitals, performance | Addy Osmani | MIT | Produto web |
| Backend | tdd e a skill da stack | Matt Pocock e referência da stack | MIT e a da stack | Node: Fastify. Python: FastAPI. Rust: Apollo |
| Otimizador de back | supabase-postgres-best-practices | Supabase | MIT | Só com Postgres |
| Teste de carga | k6 | Grafana | Apache 2.0 | Antes de ir ao ar |
| Engenheiro de IA | evaluate-rag, error-discovery, validate-evaluator | Hamel Husain e Shreya Shankar | Apache 2.0 | Produto com LLM |
| Segurança | differential-review, insecure-defaults, supply-chain-risk-auditor | Trail of Bits | CC BY-SA 4.0 | Sempre, antes do PR. Opcional: scanner Codex Security |
| Revisor de código | code-review | Matt Pocock | MIT | Sempre |
| DevOps | agentic-actions-auditor | Trail of Bits | CC BY-SA 4.0 | CI que chama agentes de IA |
| Criador de ferramentas | mcp-builder, skill-creator | Anthropic | Apache 2.0 | Quando a pessoa pedir |

**Regras da biblioteca** 💡

- Até 3 skills ativas por agente.
- Preferência: autor da tecnologia, depois especialista reconhecido, depois comunidade.
- Um método de planejamento por projeto: Matt Pocock ou EGM, não os dois.
- Bibliotecas que já trazem a própria skill, como o FastAPI, têm prioridade, porque ela acompanha a versão instalada.
- Três selos: **Recomendada** (lida e testada por nós), **Oficial** (do autor da tecnologia) e **Comunidade** (com aviso e revisão).
- Versão travada, licença e autoria visíveis. Atualização mostra o que mudou.
- Teste com e sem a skill. Se não melhorar, sai da recomendação.
- As da Trail of Bits usam CC BY-SA: exigem crédito, e adaptações mantêm a mesma licença. Instalar da origem, sem copiar para dentro da IDE.

### Mais usadas pelo mercado

Ranking geral do skills.sh em 24/12/2026. Instalação mostra popularidade, não qualidade.

| Skill | Instalações | No Guará |
|---|---|---|
| `find-skills` (Vercel) | 4,9 mi | Referência para a busca da biblioteca |
| `agent-browser` (Vercel) | 2,2 mi | Testar telas no navegador, segunda fase |
| `grill-me` (Matt Pocock) | 1,8 mi | Projetos sem código |
| `grill-with-docs` (Matt Pocock) | 1,5 mi | Planejador, padrão |
| `frontend-design` (Anthropic) | 1,3 mi | Alternativa ao `impeccable` |
| `domain-modeling` (Matt Pocock) | 1,2 mi | Glossário do projeto |
| `web-design-guidelines` (Vercel) | 1,0 mi | Revisor de interface |
| `vercel-react-best-practices` | 1,0 mi | Frontend com React |

O **Superpowers** (MIT, mais de 290 mil estrelas) é um método completo, como o do Matt Pocock. O Guará oferece os dois, mas o projeto usa um só.

## 11. Biblioteca de MCPs

- ✅ Catálogo de MCPs e ajuda para criar novos.
- 💡 Assistente de criação: descreve as ferramentas, gera o servidor, testa e instala.
- 💡 Permissão por agente e por ferramenta. Leitura é o padrão; escrita pede liberação.

## 12. Painel do repositório

✅ Um lugar para ver tudo do repositório, integrado por MCP.

| Aba | Mostra |
|---|---|
| Código | Branches, worktrees, PRs e qual agente mexe em quê |
| CI/CD | Pipelines, falhas e botão para mandar um agente corrigir |
| Deploy | Ambientes, versão no ar, histórico e rollback |
| Segurança | Falhas, dependências vulneráveis e segredos expostos |
| Observabilidade | Erros, latência, custo e passos dos agentes |
| Evals | Notas por versão e o que piorou |

💡 A integração vai nos dois sentidos:

- **Entrada:** a IDE lê GitHub, deploy e monitoramento por MCP, ou por API quando for mais confiável.
- **Saída:** a IDE oferece o próprio servidor MCP, para Claude Code e Codex consultarem tarefas, decisões, falhas e evals.

Exemplo: um erro aparece em produção, vira uma tarefa com os dados do erro, um agente corrige, os testes e a segurança passam e a pessoa aprova o PR.

## 13. Observabilidade

✅ Duas visões separadas:

- **Dos agentes da IDE:** passos, ferramentas, tokens, custo, duração e voltas de loop.
- **Do produto da pessoa:** chamadas de LLM, busca do RAG, erros, latência e custo por usuário.

💡 Usar OpenTelemetry como padrão. Remover dados sensíveis e segredos antes de gravar.

## 14. CI/CD e deploy

- ✅ A IDE ajuda a criar e ajustar o fluxo.
- 💡 Etapas: lint, testes, evals, segurança, build, ambiente de teste, produção.
- 💡 Se um eval piorar além do limite, o merge é bloqueado.
- 💡 Deploy em produção sempre pede aprovação humana e tem rollback definido.
- 💡 Começar com GitHub Actions.

### Destinos de deploy

| Ordem | Destino | Por quê |
|---|---|---|
| 1 | Vercel + Neon | Caminho natural do Next.js. O banco é externo; o Neon tem Postgres com pgvector |
| 2 | Railway | App, Postgres e processo de fundo no mesmo lugar. Melhor para indexar muitos arquivos |
| 3 | Render | Modelo parecido, com preço fixo por serviço |
| 4 | Cloudflare | Barato e rápido, mas exige adaptar a base ao ambiente dele |
| 5 | AWS | Mais controle e mais configuração. Para quem já usa |

- 💡 A base não depende do destino: usa `DATABASE_URL`, migrações e um `Dockerfile`.
- 💡 A Vercel grátis é só para uso pessoal, não comercial. A IDE avisa antes de publicar.
- 💡 Indexação em partes pequenas, para caber no tempo limite de funções.

## 15. Segurança e guardrails

**Do código criado** ✅
- Análise de código, dependências e segredos.
- Autenticação e autorização.
- Em produtos de IA: injeção de prompt, vazamento de dados e ferramentas com permissão demais.

**Da própria IDE** 💡
- Agentes limitados à pasta do projeto e a comandos permitidos.
- Segredos no cofre do sistema, nunca no prompt nem no harness.
- Skills e MCPs de terceiros com origem visível, versão travada e revisão antes de instalar.
- Texto vindo de sites, issues e logs é tratado como dado, não como ordem.
- Registro de tudo que cada agente fez.

**Referências de segurança** 💡

- **Trail of Bits:** skills de revisão, sem depender de um fornecedor de IA.
- **Codex Security (OpenAI):** é uma ferramenta de linha de comando, não uma skill. Varre o projeto ou só as mudanças, valida achados e sugere correções. Entra como opção para quem tem conta OpenAI, e o resultado (SARIF) aparece na tela de Segurança.
- **OWASP Top 10 para LLM:** lista de base para produtos com IA.

## 16. Custos

- ✅ Custo claro por agente, tarefa e projeto.
- 💡 Estimativa antes, valor ao vivo e comparação no final.
- 💡 Separar gasto de API de uso da assinatura.
- 💡 Tabela de preços atualizável, sem valores fixos no código.

## 17. Base técnica

Detalhes em `ARQUITETURA.md`.

| Camada | Escolha |
|---|---|
| App desktop | Tauri 2 |
| Núcleo | Rust com Tokio |
| Banco local | SQLite com SQLx |
| Interface | Svelte 5 com TypeScript |
| Canvas | Svelte Flow |
| Terminal | xterm.js na tela e `portable-pty` no Rust |
| Agentes | Saída estruturada do Claude Code e `app-server` do Codex. ACP depois, para outras IAs |
| Git | Git instalado na máquina, com worktrees |
| Segredos | Cofre do sistema (`keyring`) |
| Observabilidade | `tracing` e OpenTelemetry |

**Por que não GPUI (Rust puro):** ainda muda antes da versão 1.0, e canvas com blocos, terminal e vidro sairiam quase do zero. O núcleo fica separado, então trocar a interface depois é possível.

**Partes do código:** `guara-core` (grafo), `guara-agents`, `guara-harness`, `guara-git`, `guara-memory`, `guara-store`, `guara-cli` e `guara-app`.

### Aparência

- **Do Maestri:** canvas com grade leve e linhas entre blocos.
- **Do Octo:** lista de agentes por estado, com "Precisa de você" no alto.
- **Do Orca:** menu, abas e painel direito colados. Terminal, arquivo e prévia na mesma fileira de abas. Uso no rodapé.
- **Liso e compacto:** painéis separados por linha fina, letra de 13 a 14 px, cantos de 7 a 10 px. O vidro ficou só no Guarazinho.
- **Cor:** laranja do guará, `#FF8547`, como único destaque. Vermelho só para erro.
- **Personalização:** cor, tamanho, menu, painéis e layouts. A aba Aprovar não pode ser escondida.
- ❓ Tema claro: ainda sem desenho.

### Atualizações

- Cada versão marcada no GitHub gera os instaladores e aparece como atualização no app.
- A atualização é assinada. A chave precisa de cópia segura: sem ela, quem já instalou não recebe versões novas.
- Canais: estável e beta.
- Nunca atualiza com agente rodando.
- A biblioteca de skills fica em outro repositório e atualiza sem precisar de nova versão do app.
- **Windows:** sem certificado aparece aviso ao instalar. O serviço da Microsoft não atende o Brasil; tentar a SignPath Foundation, gratuita para open source.

### Nome

- `guara` está livre no crates.io, mas ocupado no npm e no PyPI. No PyPI é um framework brasileiro de testes chamado Guará.
- `guara-ide` está livre nos três (verificado em 24/12/2026).
- ❓ Falta consultar a marca no INPI e os domínios.

## 18. Requisitos funcionais

Mesmos códigos do arquivo `requisitos.excalidraw`. Fases propostas pelo conselho Claude + Codex e ajustadas pelas suas decisões. Em 29/12/2026, os 34 requisitos da primeira versão viraram 16 no MVP e 18 em seguida. Critério: só entra o que falta para concluir uma tarefa do começo ao fim.

### Começar e planejar

| Código | Requisito | Fase |
|---|---|---|
| RF-01 | ✅ Criar projeto do zero ou da base RAG | Em seguida |
| RF-02 | ✅ Abrir repositório existente e detectar a tecnologia | MVP |
| RF-03 | 💡 Checar pré-requisitos e login dos agentes | MVP |
| RF-04 | ✅ Entrevistar e gerar plano editável com critérios de aceite | Em seguida |
| RF-05 | ✅ Dividir o plano em tarefas com dependências | Em seguida |
| RF-48 | ✅ Quadro de tarefas opcional, ligado aos agentes | Em seguida |
| RF-54 | ✅ Modo guiado para iniciantes | Segunda fase |
| RF-06 | ✅ Outras cinco bases prontas | Depois |

### Harness e recomendação

| Código | Requisito | Fase |
|---|---|---|
| RF-07 | ✅ Harness versionado, sem segredos e com migração | MVP |
| RF-08 | ✅ Recomendar agentes e skills pela stack e pelo objetivo, com o motivo | Em seguida |
| RF-49 | ✅ Memória própria do Guará, comum às IAs e à equipe pelo Git | MVP |
| RF-09 | ✅ Conselheiro técnico: RAG, workflow ou agente? | Segunda fase |
| RF-10 | ✅ Harness para outros tipos de projeto | Segunda fase |
| RF-56 | ✅ Índice local do código, para a IA ler menos | Segunda fase |

### Agentes e execução

| Código | Requisito | Fase |
|---|---|---|
| RF-11 | ✅ Claude Code e Codex no mesmo projeto | MVP |
| RF-12 | 💡 Pausar, cancelar e retomar após queda | MVP |
| RF-13 | ✅ Loops com limite de voltas, tempo e gasto | MVP |
| RF-50 | ✅ Criar agentes próprios: papel, modelo e skills | Em seguida |
| RF-14 | ✅ Modo híbrido: uma IA faz, outra revisa | MVP |
| RF-15 | ✅ Agentes em paralelo, cada um no seu worktree | MVP |
| RF-57 | ✅ Modelo certo por tarefa, subindo de nível só se falhar | Em seguida |
| RF-16 | ✅ Agentes de segurança e otimização | Segunda fase |
| RF-17 | ✅ Conselho entre as IAs conectadas: ideia, segurança, arquitetura | Segunda fase |

### Canvas

| Código | Requisito | Fase |
|---|---|---|
| RF-18 | ✅ Ver o fluxo ao vivo, com estado e custo | Em seguida |
| RF-19 | ✅ Configurar blocos: agente, modelo e skills | Em seguida |
| RF-20 | ✅ Desenhar e ajustar o fluxo a partir de um grafo padrão | Em seguida |
| RF-51 | ✅ Salvar e reutilizar times e fluxos próprios | Segunda fase |
| RF-21 | ✅ Anotações e desenho livre | Depois |

### Skills e MCPs

| Código | Requisito | Fase |
|---|---|---|
| RF-22 | ✅ Skills recomendadas, com origem, licença e versão travada | Em seguida |
| RF-23 | ✅ Skills próprias de front, back, otimização e segurança | Segunda fase |
| RF-24 | ✅ Catálogo de MCPs com permissão por ferramenta | Segunda fase |
| RF-25 | ✅ Assistentes para criar skills e MCPs | Depois |
| RF-26 | 💡 Biblioteca pública | Depois |

### Engenharia de IA e evals

| Código | Requisito | Fase |
|---|---|---|
| RF-27 | ✅ 30 casos de teste de exemplo, editáveis | Em seguida |
| RF-28 | ✅ Medir busca e resposta separadamente | Em seguida |
| RF-29 | ✅ Comparar chunking, busca e modelos | Segunda fase |
| RF-30 | ✅ Juiz calibrado com notas humanas | Segunda fase |
| RF-31 | ✅ Ataques simulados ao produto | Segunda fase |
| RF-52 | ✅ Testes de carga com limite de gasto | Segunda fase |

### Segurança

| Código | Requisito | Fase |
|---|---|---|
| RF-32 | 💡 Modo restrito até a pessoa confiar no repositório | MVP |
| RF-33 | ✅ Permissões de leitura, escrita, comandos e rede | MVP |
| RF-34 | 💡 Segredos no cofre do sistema | Em seguida |
| RF-35 | 💡 Mostrar quais dados saem da máquina | Em seguida |
| RF-36 | ✅ Análise de código e dependências | Segunda fase |

### Repositório e entrega

| Código | Requisito | Fase |
|---|---|---|
| RF-55 | ✅ Conectar ao GitHub: commit e PR. Criar repositório fica para depois do MVP | MVP |
| RF-37 | ✅ Aprovar o diff antes de incorporar | MVP |
| RF-38 | ✅ Gerar CI com testes e evals | Em seguida |
| RF-39 | ✅ Painel de PRs, CI e falhas | Segunda fase |
| RF-40 | ✅ Mandar um agente corrigir o CI | Segunda fase |
| RF-41 | ✅ Deploy guiado e rollback com aprovação | Segunda fase |
| RF-42 | 💡 MCP próprio da IDE | Depois |

### Custos e observabilidade

| Código | Requisito | Fase |
|---|---|---|
| RF-43 | ✅ Uso por etapa: medido, estimado ou desconhecido | MVP |
| RF-44 | 💡 Teto estimado, com interrupção automática | MVP |
| RF-45 | ✅ Registro de passos, ferramentas e duração | MVP |
| RF-53 | ✅ Painel visual: custo do desenvolvimento e qualidade do produto | Em seguida |
| RF-58 | ✅ Mostrar aproveitamento do cache e desperdício | Em seguida |
| RF-46 | ✅ Tracing do produto criado | Segunda fase |
| RF-59 | 💡 Medir economia comparando com e sem cada recurso | Segunda fase |
| RF-47 | 💡 Erro em produção vira tarefa | Depois |

## 19. Requisitos não funcionais 💡

| Código | Meta |
|---|---|
| RNF-01 | Interface utilizável em até 5 s, em 95% das aberturas |
| RNF-02 | Padrão de 3 tentativas por etapa e 30 min por tarefa |
| RNF-03 | Após uma queda, perder no máximo 10 s de estado |
| RNF-04 | 100% das mudanças visíveis em diff antes do merge |
| RNF-05 | 100% das execuções com agente, modelo, duração e uso disponível |
| RNF-06 | Segredos conhecidos mascarados nos registros |
| RNF-07 | Windows, macOS e Linux, começando pelo Windows |
| RNF-08 | A base criada roda sem a IDE |

## 20. Conselho de 24/12/2026

Claude e Codex responderam separadamente e depois debateram uma rodada.

| Tema | Claude defendeu | Codex respondeu | Resultado 💡 |
|---|---|---|---|
| Fornecedores na primeira versão | Os dois, um por execução, para o motor não nascer preso a um CLI | Queria só um. Cedeu | Você decidiu: as duas juntas no mesmo projeto |
| Controle de gasto | Reservar por etapa e interromper no teto | Queria reservar por chamada. Cedeu | Teto estimado, com aviso de possível estouro |
| Agentes em paralelo | Até dois, se não tocarem os mesmos arquivos | Manteve: arquivos diferentes ainda disputam dependências e contratos | Você decidiu: paralelo já na primeira versão |
| Canvas | Ver ao vivo e configurar; desenhar depois | Meio-termo: configurar sem desligar etapas obrigatórias | Você decidiu: desenho já na primeira versão, partindo do padrão. Em 29/12, foi para depois do MVP |
| CI gerado pela IDE | Sem evals no CI, a piora passa | Queria cortar. Cedeu | Você decidiu: testes e CI já na primeira versão. Em 29/12, o CI foi para depois do MVP |
| Casos de avaliação | 30, com busca e resposta separadas | Sugeriu 20. Meio-termo: separar importa mais que a quantidade | 30 casos de exemplo, sem prometer que garantem qualidade |

**Concordaram desde o início:**

- Escopo grande demais é o maior risco
- Harness versionado é a peça central
- Começar por uma base RAG
- Deixar deploy e biblioteca pública para depois

**Os dois tinham esquecido:**

- Termos dos fornecedores e licenças das skills
- Diagnóstico de instalação e de login
- Referência inicial do RAG antes de ler os evals
- Abrir um repositório não pode liberar os scripts dele

### Teste antes de construir

Proposta do Codex, até duas semanas: 8 devs que programam, mas são novos em IA, fazem duas tarefas equivalentes de RAG, uma com o agente que já usam e outra com um protótipo simples do nosso fluxo. Metade começa por cada lado.

- **Medir:** conclusão aceita por avaliador que não sabe qual método foi usado, tempo ativo, custo e falhas nos evals.
- **Parar se:** o protótipo não melhorar a conclusão nem o esforço, e a maioria preferir o agente direto.
- **Limite:** oito pessoas ajudam a descartar uma ideia ruim, mas não provam estatisticamente uma boa.

## 21. Ordem de construção ✅

Fechada com o André em 29/12/2026. O MVP tem 16 requisitos e [14 telas e painéis](TELAS.md#3-telas-do-guará).

**O que o MVP faz:** abrir um projeto, pedir uma tarefa, o Claude ou o Codex escrever em uma cópia, o outro revisar, a pessoa aprovar e o PR sair no nome dela.

**Fica pronto quando:** a equipe usar o Guará por uma semana para construir o próprio Guará, sem voltar para outro app.

**Duas diferenças que não saem do MVP**, para ele não virar um Orca menor:

- Uma IA faz e a outra revisa.
- A memória é a mesma para o Claude e o Codex.

**Etapa 0: a prova do terminal**, fora do repositório, com os 5 itens da [especificação](specs/mvp.md#antes-de-tudo-a-prova).

**Etapa 1: o motor, por linha de comando** (issues 2 a 11, a rever depois da prova)

1. Abrir o Claude Code e o Codex originais, com hooks: login, execução, parada e uso.
2. Cópia separada por tarefa, com até 3 agentes ao mesmo tempo.
3. Esteiras pequena, média e grande, com testes, até 3 tentativas e revisão pela outra IA.
4. Eventos gravados, para retomar depois de uma queda.
5. Memória e ajustes mínimos em `.guara/`.

**Etapa 2: o app** (issues ainda não criadas)

6. Primeiro uso, confiar na pasta e pasta aberta.
7. Tela Agora: terminal, Nova tarefa com a esteira, perguntas, parar e descartar.
8. Mudanças, checagens, commit, PR e juntar.
9. Falhas, limite do plano, memória e ajustes simples.

**Etapa 3: a prova**

10. Uma semana de uso pela equipe.
11. Medir em 10 tarefas reais contra o uso direto dos programas.

**Em seguida:** projeto do zero, entrevista e plano, fluxo em blocos, quadro de tarefas, skills e agentes próprios, CI, painel de custo, Guarazinho e base RAG com evals. O teste com 8 pessoas de fora vem antes de abrir ao público.

Depois disso: conselho, agentes de segurança e otimização, testes de carga, deploy guiado, modo guiado e fluxos reutilizáveis.

## 22. Decisões tomadas ✅

- **Público:** dev que já programa e também iniciante. 💡 Validar primeiro com devs.
- **MVP:** 14 telas e painéis e 16 requisitos, fechado em 29/12/2026.
- **Paralelo:** já no MVP.
- **Fluxo em blocos:** logo depois do MVP. Troca a decisão de 24/12/2026, que o colocava na primeira versão.
- **Esteiras:** vêm modelos prontos por tamanho de tarefa, e a pessoa duplica, ajusta e salva as suas. Ver [ESTEIRAS.md](ESTEIRAS.md).
- **Terminal:** o programa original em cada tarefa, supervisionado por hooks.
- **Modos:** Perguntar tudo, Livre na cópia (padrão) e Livre total, com quatro travas em todos.
- **Sistemas:** Windows, Mac e Linux desde o MVP.
- **Uma IA ou duas:** funciona com uma e recomenda as duas.
- **Outras IAs:** depois do MVP, pelo OpenCode.
- **Skills de base:** as do Matt Pocock, no máximo 4 por agente.
- **Infra e automação:** depois do MVP. Infra começa só lendo.
- **Várias IAs:** trabalham no mesmo projeto sem perder o contexto.
- **Personalização:** agentes, skills e fluxo podem ser trocados.
- **Skills:** recomendadas pela linguagem, stack e objetivo.
- **Quadro de tarefas:** opcional.
- **Nome:** Guará. Identificador técnico: `guara-ide`.
- **Origem:** do zero e em Rust. Privado por enquanto, open source depois.
- **Stack:** Rust e Tauri 2, detalhada na seção 17.
- **Agentes em paralelo:** 3 por padrão, ajustável.
- **Base RAG:** do zero, com Next.js, Postgres e pgvector.
- **Primeiro deploy:** Vercel com Neon. Railway em seguida.
- **Fechar a janela:** o Guará vai para perto do relógio e os agentes continuam em um motor separado.
- **Memória:** própria e embutida. Curta no computador, longa no Git, compartilhada com a equipe.
- **Conflito entre agentes:** um agente resolve, os testes rodam e a pessoa aprova.
- **Mudança de plano:** detalhe é do agente, dúvida é do planejador, o que é grande é da pessoa.
- **Licença:** Apache 2.0.
- **Economia de tokens:** faz parte do produto e é medida pelo custo por tarefa aprovada.
- **Git e testes:** no MVP. **CI:** logo em seguida. Deploy guiado na segunda fase.
- **GitHub:** repositório privado em `andredeomondes/guara`. A organização `guara-ide` fica guardada para quando houver equipe.
- **Autoria:** criado por André Deomondes. Só pessoas aparecem como autoras.
- **Aparência:** lisa e compacta, com Orca, Octo e Maestri como referência.
- **Atualização:** automática, a partir das versões publicadas no GitHub.


## 23. Decisões em aberto ❓

1. Símbolo: decidido em 29/12/2026. Lobo-guará formando o G, desenho do André, em `docs/marca/guara.svg`
2. Embeddings da base RAG? Sugestão: OpenAI por padrão, trocável
3. Idiomas do app? Sugestão: português e inglês desde o início
4. Telemetria? Sugestão: nenhuma por padrão
5. Limite da assinatura: decidido em 29/12/2026. Avisar, salvar e oferecer esperar ou usar a outra IA. Nunca trocar de conta sozinho
