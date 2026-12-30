# Skills

As regras da biblioteca estão em [funcionalidades.md](../produto/funcionalidades.md#biblioteca-de-skills).

## Por agente do Guará 💡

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

## Mais usadas pelo mercado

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

## Para construir o próprio Guará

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

## Para planejar telas

| Passo | Skill | Resultado |
|---|---|---|
| 1 | `wayfinder` | Mapa das decisões do produto |
| 2 | `grill-with-docs` | Regras e termos de cada tela |
| 3 | `prototype` | Protótipo descartável |
| 4 | `impeccable` (`shape` e `critique`) | Direção visual e crítica |
| 5 | `to-spec` | Especificação por tela |
| 6 | `to-tickets` | Tarefas com dependências |
