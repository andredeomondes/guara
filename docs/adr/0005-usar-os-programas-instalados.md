# 0005: usar o Claude Code e o Codex já instalados

**Situação:** aceita
**Data:** 24/12/2026

## Problema

O Guará precisa conversar com as IAs sem pedir senha nem cobrar por fora do plano da pessoa.

## Decisão

O Guará chama os programas que a pessoa já tem, com o login feito em cada um. Não lê nem guarda senha ou token. Outras IAs entram depois do MVP, também por um programa instalado.

## Consequências

- Uma atualização deles pode quebrar o Guará. Por isso o diagnóstico compara com a versão testada.
- O limite do plano da pessoa também vale aqui.
