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
| [0007](0007-terminal-original-com-hooks.md) | Terminal original, supervisionado por hooks | Aceita, supervisão provada no Windows |
| [0008](0008-motor-em-processo-separado.md) | Motor em um processo separado da janela | Aceita |
| [0009](0009-esteira-em-passos-iguais.md) | Esteira feita de passos com a mesma forma | Aceita |
| [0010](0010-travas-que-nenhum-modo-remove.md) | Quatro travas que nenhum modo remove | Aceita |
| [0011](0011-uma-pasta-de-login-por-perfil.md) | Uma pasta de login por perfil | Aceita |

As onze foram tomadas pelo André antes de a equipe entrar. Quem discordar abre um PR com uma ADR nova. Decisão de produto, fácil de mudar, fica em [decisoes.md](../produto/decisoes.md).

## Quando escrever uma

Só quando as três respostas forem sim:

1. É caro mudar de ideia depois?
2. Quem ler o código vai estranhar e perguntar por quê?
3. Havia outra opção boa?

Se faltar uma, não precisa. O critério vem da skill `domain-modeling`, do Matt Pocock.

## Modelo

```
# NNNN: título

**Situação:** proposta | aceita | substituída pela NNNN
**Data:** dia/mês/ano

## Problema
## Decisão
## O que ficou de fora (se valer lembrar)
## Consequências
```
