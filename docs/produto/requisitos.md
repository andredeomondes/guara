# Requisitos

**Legenda:** ✅ decidido · 💡 sugestão, ainda não aprovada · ❓ em aberto

| Fase | Quantos |
|---|---|
| MVP | 19 |
| Em seguida | 20 |
| Segunda fase | 18 |
| Depois | 8 |

Só entra no MVP o que falta para concluir uma tarefa do começo ao fim. O código de um requisito nunca muda nem é reaproveitado. As telas estão em [telas.md](telas.md).

## Funcionais

### Começar e planejar

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-01 | ✅ Criar projeto do zero ou da base RAG | Em seguida | T03 |
| RF-02 | ✅ Abrir repositório existente e detectar a tecnologia | MVP | T33 |
| RF-03 | 💡 Checar pré-requisitos e login dos agentes | MVP | T01 |
| RF-04 | ✅ Entrevistar e gerar plano editável com critérios de aceite | Em seguida | T05 |
| RF-05 | ✅ Dividir o plano em tarefas com dependências | Em seguida | T05, T09 |
| RF-48 | ✅ Quadro de tarefas opcional, ligado aos agentes | Em seguida | T09 |
| RF-54 | ✅ Modo guiado para iniciantes | Segunda fase | T70 |
| RF-06 | ✅ Outras cinco bases prontas | Depois | T28 |

### Harness e recomendação

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-07 | ✅ Harness versionado, sem segredos e com migração | MVP | T33, T67, T34 |
| RF-08 | ✅ Recomendar agentes e skills pela stack e pelo objetivo, com o motivo | Em seguida | T06 |
| RF-49 | ✅ Memória própria do Guará, comum às IAs e à equipe pelo Git | MVP | T30 |
| RF-09 | ✅ Conselheiro técnico: RAG, workflow ou agente? | Segunda fase | T71 |
| RF-10 | ✅ Harness para outros tipos de projeto | Segunda fase | T67 |
| RF-56 | ✅ Índice local do código, para a IA ler menos | Segunda fase | T53 |

### Agentes e execução

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-11 | ✅ Claude Code e Codex no mesmo projeto | MVP | T80, T07, T66 |
| RF-12 | 💡 Pausar, cancelar e retomar após queda | MVP | T78, T38, T07 |
| RF-13 | ✅ Loops com limite de voltas, tempo e gasto | MVP | T78, T66, T07 |
| RF-50 | ✅ Criar agentes próprios: papel, modelo e skills | Em seguida | T55 |
| RF-14 | ✅ Modo híbrido: uma IA faz, outra revisa | MVP | T16, T67, T07 |
| RF-15 | ✅ Agentes em paralelo, cada um no seu worktree | MVP | T78, T36 |
| RF-57 | ✅ Modelo por passo da esteira, subindo de nível só se falhar | MVP | T80, T82, T55 |
| RF-60 | ✅ Esteiras prontas por tamanho, que a pessoa duplica, ajusta e salva | MVP | T80 |
| RF-61 | ✅ Agentes continuam com a janela fechada | MVP | T78, T38, T61 |
| RF-62 | ✅ Outras IAs, pelo OpenCode | Em seguida | T31, T62 |
| RF-65 | ✅ Vários perfis, cada um com as suas contas, e cada projeto ligado a um | Em seguida | T63 |
| RF-16 | ✅ Agentes de segurança e otimização | Segunda fase | T23, T26 |
| RF-17 | ✅ Conselho entre as IAs: ideia, segurança, arquitetura | Segunda fase | T13 |

### Canvas

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-18 | ✅ Ver o fluxo ao vivo, com estado e custo | Em seguida | T07, T66 |
| RF-19 | ✅ Configurar passos no canvas: agente, modelo e skills | Em seguida | T08 |
| RF-20 | ✅ Desenhar e ajustar a esteira no canvas | Em seguida | T07, T62 |
| RF-51 | ✅ Editor visual, times salvos e importar esteira de outra pessoa | Em seguida | T56 |
| RF-21 | ✅ Anotações e desenho livre | Depois | T66 |

### Skills e MCPs

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-22 | ✅ Skills recomendadas, com origem, licença e versão travada | Em seguida | T25, T54 |
| RF-23 | ✅ Skills próprias de front, back, otimização e segurança | Segunda fase | T25 |
| RF-24 | ✅ Catálogo de MCPs com permissão por ferramenta | Segunda fase | T27 |
| RF-25 | ✅ Assistentes para criar skills e MCPs | Depois | T29 |
| RF-26 | 💡 Biblioteca pública | Depois | T25 |

### Engenharia de IA e evals

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-27 | ✅ 30 casos de teste de exemplo, editáveis | Em seguida | T21 |
| RF-28 | ✅ Medir busca e resposta separadamente | Em seguida | T21 |
| RF-29 | ✅ Comparar chunking, busca e modelos | Segunda fase | T22 |
| RF-30 | ✅ Juiz calibrado com notas humanas | Segunda fase | T21 |
| RF-31 | ✅ Ataques simulados ao produto | Segunda fase | T23 |
| RF-52 | ✅ Testes de carga com limite de gasto | Segunda fase | T24 |

### Segurança

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-32 | 💡 Modo restrito até a pessoa confiar no repositório | MVP | T04 |
| RF-33 | ✅ Permissões de leitura, escrita, comandos e rede | MVP | T04, T31, T55, T34 |
| RF-34 | 💡 Segredos no cofre do sistema | Em seguida | T31 |
| RF-35 | 💡 Mostrar quais dados saem da máquina | Em seguida | T60 |
| RF-36 | ✅ Análise de código e dependências | Segunda fase | T23 |

### Repositório e entrega

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-55 | ✅ Conectar ao GitHub: commit e PR. Criar repositório fica para depois do MVP | MVP | T78, T79, T46, T63 |
| RF-37 | ✅ Aprovar o diff antes de incorporar | MVP | T78, T15 |
| RF-38 | ✅ Gerar CI com testes e evals | Em seguida | T47, T67 |
| RF-39 | ✅ Painel de PRs, CI e falhas | Segunda fase | T17 |
| RF-40 | ✅ Mandar um agente corrigir o CI | Segunda fase | T49 |
| RF-41 | ✅ Deploy guiado e rollback com aprovação | Segunda fase | T18 |
| RF-63 | ✅ Automação por horário e por evento | Depois | T57, T58 |
| RF-64 | ✅ Cuidar de infra, começando pela Hostinger e só lendo | Depois | T51 |
| RF-42 | 💡 MCP próprio da IDE | Depois | Não precisa |

### Custos e observabilidade

| Código | Requisito | Fase | Telas |
|---|---|---|---|
| RF-43 | ✅ Uso por etapa: medido, estimado ou desconhecido | MVP | T78, T19 |
| RF-44 | 💡 Teto estimado, com interrupção automática | MVP | T31, T08 |
| RF-45 | ✅ Registro de passos, ferramentas e duração | MVP | T78, T20 |
| RF-53 | ✅ Painel visual: custo do desenvolvimento e qualidade do produto | Em seguida | T19 |
| RF-58 | ✅ Mostrar aproveitamento do cache e desperdício | Em seguida | T53 |
| RF-46 | ✅ Tracing do produto criado | Segunda fase | T72 |
| RF-59 | 💡 Medir economia comparando com e sem cada recurso | Segunda fase | T53 |
| RF-47 | 💡 Erro em produção vira tarefa | Depois | T72 |

## Não funcionais 💡

| Código | Meta |
|---|---|
| RNF-01 | Interface utilizável em até 5 s, em 95% das aberturas |
| RNF-02 | Padrão de 3 tentativas por etapa e 30 min por tarefa |
| RNF-03 | Após uma queda, perder no máximo 10 s de estado |
| RNF-04 | 100% das mudanças visíveis em diff antes do merge |
| RNF-05 | 100% das execuções com agente, modelo, duração e uso disponível |
| RNF-06 | Segredos conhecidos mascarados nos registros |
| RNF-07 | Windows, macOS e Linux, testados em cada PR |
| RNF-08 | A base criada roda sem a IDE |
| RNF-09 | Todo texto de tela em português e inglês |
| RNF-10 | O Guará não envia nenhum dado de uso para nós |
