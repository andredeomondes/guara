# 0004: memória em Markdown, com SQLite como índice

**Situação:** aceita
**Data:** 24/12/2026

## Problema

Claude, Codex e a equipe precisam lembrar das mesmas decisões, sem servidor e sem instalar nada a mais.

## Decisão

O arquivo em Markdown é a fonte e vai para o Git. O SQLite é só um índice e pode ser recriado. Nada entra na memória da equipe sem aprovação de uma pessoa. O mem0 ficou de fora.

## Consequências

- Memória é revisada no PR, como código.
- O filtro de segredos roda antes de gravar.
- Os detalhes estão em [memoria.md](../arquitetura/memoria.md).
