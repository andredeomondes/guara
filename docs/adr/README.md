# Decisões de arquitetura

Uma decisão por arquivo. Decisão antiga não se apaga: a nova aponta para a que substituiu.

| Nº | Decisão | Situação |
|---|---|---|
| [0001](0001-app-proprio-do-zero.md) | App próprio, do zero, em Rust | Aceita |
| [0002](0002-tauri-e-svelte.md) | Tauri 2 com Svelte 5 na interface | Aceita |
| [0003](0003-motor-separado-da-interface.md) | Motor separado da interface | Aceita |
| [0004](0004-memoria-em-markdown.md) | Memória em Markdown, com SQLite como índice | Aceita |
| [0005](0005-usar-os-programas-instalados.md) | Usar o Claude Code e o Codex já instalados | Aceita |
| [0006](0006-autoria-so-de-pessoas.md) | Autoria só de pessoas | Aceita |

As seis foram tomadas pelo André antes de a equipe entrar. Quem discordar abre um PR com uma ADR nova.

## Modelo

```
# NNNN: título

**Situação:** proposta | aceita | substituída pela NNNN
**Data:** dia/mês/ano

## Problema
## Decisão
## Consequências
```
