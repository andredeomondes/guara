# Visão do produto

> A IDE que já vem com o harness: você diz o que quer criar, ela monta o time de agentes, as skills, os MCPs, os testes e as proteções, e explica por quê.

**Legenda:** ✅ decidido · 💡 sugestão, ainda não aprovada · ❓ em aberto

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

## Jornada

1. ✅ A pessoa começa do zero, escolhe uma base pronta ou abre uma pasta existente.
2. 💡 A IDE detecta linguagens, frameworks, testes, CI e deploy existentes.
3. ✅ Ajuda a planejar: entrevista, especificação e tarefas.
4. ✅ Recomenda time, skills e MCPs.
5. ✅ Mostra a esteira da tarefa, e a pessoa ajusta.
6. 💡 A pessoa aprova o plano e o custo estimado.
7. ✅ Os agentes executam em paralelo, com testes e revisão.
8. 💡 Os evals e a segurança liberam ou bloqueiam o PR.
9. ✅ CI/CD, deploy e observabilidade ficam visíveis no mesmo lugar.

## Formas de começar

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

Cada base já traz a sua pasta `.guara/`. Em projeto existente, só essa pasta é instalada.

A base é copiada para o repositório da pessoa. O código é dela, sem dependência da IDE para rodar.
