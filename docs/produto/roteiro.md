# Roteiro

A ordem das coisas, sem datas. O que cada fase contém está em [requisitos.md](requisitos.md).

## Etapa 0: a prova do terminal

Fora do repositório, com os 5 itens da [especificação](mvp.md#antes-de-tudo-a-prova).

## Etapa 1: o motor, por linha de comando

Issues 2 a 11, a rever depois da prova.

1. Abrir o Claude Code e o Codex originais, com hooks: login, execução, parada e uso.
2. Cópia separada por tarefa, com até 3 agentes ao mesmo tempo.
3. Esteiras pequena, média e grande, com testes, até 3 tentativas e revisão pela outra IA.
4. Eventos gravados, para retomar depois de uma queda.
5. Memória e ajustes mínimos em `.guara/`.

## Etapa 2: o app

6. Primeiro uso, confiar na pasta e pasta aberta.
7. Tela Agora: terminal, Nova tarefa com a esteira, perguntas, parar e descartar.
8. Mudanças, checagens, commit, PR e juntar.
9. Falhas, limite do plano, memória e ajustes simples.

## Etapa 3: a prova

10. Uma semana de uso pela equipe.
11. Medir em 10 tarefas reais contra o uso direto dos programas.

## Em seguida

1. Vários perfis e contas. A base já vem pronta do MVP.
2. Projeto do zero.
3. Editor visual e importação.
4. Outras IAs, pelo [OpenCode](https://opencode.ai).
5. Conselho: cada IA responde sozinha, critica as outras e uma junta tudo. Só para arquitetura, porque custa várias vezes mais.
6. Automação por horário e por [MCP Events](https://modelcontextprotocol.io/extensions/events/overview.md). O texto de um evento é dado, nunca ordem.
7. Infra, começando pela Hostinger e só lendo: ver, avisar e sugerir. Mudar exige o sim da pessoa. Apagar exige backup antes.

Entram também: entrevista e plano em tela própria, quadro de tarefas, agentes próprios, CI gerado, painel de custo, Guarazinho e a base RAG com evals.

## Antes da primeira versão pública

O teste com 8 pessoas de fora, descrito no [conselho de 24/12/2026](../historico/2026-12-24-conselho.md#teste-antes-de-construir), e a lista de [abrir-ao-publico.md](../abrir-ao-publico.md).

## Mais para frente

Agentes de segurança e otimização, testes de carga, deploy guiado e modo guiado para iniciantes.
