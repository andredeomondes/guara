# 0003: motor separado da interface

**Situação:** aceita
**Data:** 24/12/2026

## Problema

A mesma lógica serve ao app e à linha de comando, e precisa de teste sem abrir janela.

## Decisão

O `guara-core` cuida de fluxo, estados e limites. Ele não chama IA, Git nem interface. O `guara-cli` e o `guara-app` não têm regra própria.

## Consequências

- A primeira entrega pode ser só por linha de comando.
- Cada parte nova em `crates/` nasce na tarefa que precisar dela, não antes.
