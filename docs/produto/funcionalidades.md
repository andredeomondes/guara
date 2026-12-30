# Funcionalidades

O que o Guará faz, por área. A fase de cada uma está em [requisitos.md](requisitos.md).

**Legenda:** ✅ decidido · 💡 sugestão, ainda não aprovada · ❓ em aberto

## Agentes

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

## Execução em paralelo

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

## Canvas e esteiras

- ✅ A pessoa desenha o time e o fluxo, como no Maestri.
- 💡 O desenho é o programa: passos e linhas viram a esteira que roda.
- 💡 Tipos de passo: agente, teste, eval, conselho, aprovação humana, deploy e nota.
- 💡 Todo loop tem limite de voltas, teto de gasto e parada em erro repetido.
- 💡 A esteira roda em código Rust. A IA planeja e revisa, mas não controla o fluxo.
- ✅ Vêm esteiras prontas, e a pessoa duplica, ajusta ou desenha a sua.
- ✅ Quadro de tarefas opcional: mover um cartão para "fazer" entrega a tarefa ao time.

Como uma esteira funciona está em [esteiras.md](../arquitetura/esteiras.md).

## Conselho

- ✅ As IAs conectadas debatem ideia, segurança ou arquitetura quando a pessoa ativa a opção.
- 💡 De 2 a 4 participantes, com o custo mostrado antes.
- 💡 Respostas independentes, uma rodada de crítica, resumo das divergências, decisão da pessoa.
- 💡 A decisão fica registrada no projeto.

## Biblioteca de skills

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

**Regras da biblioteca** 💡

- Até 3 skills ativas por agente.
- Preferência: autor da tecnologia, depois especialista reconhecido, depois comunidade.
- Um método de planejamento por projeto: Matt Pocock ou EGM, não os dois.
- Bibliotecas que já trazem a própria skill, como o FastAPI, têm prioridade, porque ela acompanha a versão instalada.
- Três selos: **Recomendada** (lida e testada por nós), **Oficial** (do autor da tecnologia) e **Comunidade** (com aviso e revisão).
- Versão travada, licença e autoria visíveis. Atualização mostra o que mudou.
- Teste com e sem a skill. Se não melhorar, sai da recomendação.
- As da Trail of Bits usam CC BY-SA: exigem crédito, e adaptações mantêm a mesma licença. Instalar da origem, sem copiar para dentro da IDE.

A seleção por agente está em [pesquisa/skills.md](../pesquisa/skills.md).

## Biblioteca de MCPs

- ✅ Catálogo de MCPs e ajuda para criar novos.
- 💡 Assistente de criação: descreve as ferramentas, gera o servidor, testa e instala.
- 💡 Permissão por agente e por ferramenta. Leitura é o padrão; escrita pede liberação.

## Painel do repositório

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

## Observabilidade

✅ Duas visões separadas:

- **Dos agentes da IDE:** passos, ferramentas, tokens, custo, duração e voltas de loop.
- **Do produto da pessoa:** chamadas de LLM, busca do RAG, erros, latência e custo por usuário.

💡 Usar OpenTelemetry como padrão. Remover dados sensíveis e segredos antes de gravar.

## CI/CD e deploy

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

## Custos

- ✅ Custo claro por agente, tarefa e projeto.
- 💡 Estimativa antes, valor ao vivo e comparação no final.
- 💡 Separar gasto de API de uso da assinatura.
- 💡 Tabela de preços atualizável, sem valores fixos no código.

## Ajuda para criar produtos com IA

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
