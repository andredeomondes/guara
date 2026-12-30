# 0002: Tauri 2 com Svelte 5 na interface

**Situação:** aceita
**Data:** 24/12/2026

## Problema

O app precisa de terminal, canvas com blocos e boa leitura de código, em Windows, macOS e Linux.

## Decisão

Tauri 2 na janela, Svelte 5 com TypeScript na interface, Svelte Flow no canvas e xterm.js com `portable-pty` no terminal. GPUI, em Rust puro, ficou de fora: ainda muda antes da 1.0, e quase tudo sairia do zero.

## Consequências

- A interface não é Rust.
- A aparência depende do navegador de cada sistema, então os três precisam de teste.
- Trocar a interface depois é possível, por causa da [0003](0003-motor-separado-da-interface.md).
