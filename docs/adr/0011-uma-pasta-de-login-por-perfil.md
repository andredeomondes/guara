# 0011: uma pasta de login por perfil

**Situação:** aceita
**Data:** 29/12/2026

## Problema

A mesma pessoa pode ter uma conta pessoal, uma da empresa e outras de clientes. O código da empresa não pode ir para a conta pessoal, e trocar de conta não pode pedir login de novo.

## Decisão

Cada perfil tem uma pasta própria de login para cada programa, usando o caminho oficial deles: `CLAUDE_CONFIG_DIR` no Claude Code e `CODEX_HOME` no Codex. Um perfil tem no máximo uma conta de cada IA. Mais contas do Claude são mais perfis.

O projeto fica ligado a um perfil. Essa ligação mora só no computador da pessoa, nunca em `.guara/`.

## O que ficou de fora

- **Trocar a credencial na mesma pasta:** duas contas não rodam juntas, e o Guará teria que mexer em senha.
- **Escolher a conta em cada tarefa:** fácil de errar e mandar código da empresa para a conta pessoal.
- **Rodízio de contas quando o limite acaba:** burla o limite do plano. O Guará não faz.

## Consequências

- O motor recebe o perfil em toda sessão, desde o MVP, mesmo que só exista um.
- Os hooks precisam ser instalados e autorizados em cada perfil.
- Os detalhes estão em [contas.md](../arquitetura/contas.md).
