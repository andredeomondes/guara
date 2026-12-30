# 0008: motor em um processo separado da janela

**Situação:** aceita
**Data:** 29/12/2026

## Problema

Se a janela fechar, travar ou atualizar, os agentes não podem morrer no meio do trabalho.

## Decisão

O motor é um programa próprio, sem janela, dono dos terminais, dos hooks, dos testes e do banco. A janela só mostra e manda pedidos. Ela se reconecta quando abre de novo.

## O que ficou de fora

- **Parar tudo ao fechar:** mais simples, mas perde trabalho.
- **Um processo só, perto do relógio:** sobrevive ao fechar, mas não a uma queda ou atualização. Trocar depois obrigaria a refazer o terminal.

## Consequências

- É uma das partes mais difíceis do MVP, nos três sistemas.
- O motor liga com o app e desliga sozinho quando não há agente rodando.
- Só a janela fala com o motor, com uma chave própria.
- Com a janela fechada, uma pergunta vira aviso do sistema. O motor nunca aprova sozinho.
- Se o computador reiniciar, os agentes caem, e a tela Retomar mostra onde cada um parou.
- Completa a [0003](0003-motor-separado-da-interface.md), que separa o código. Esta separa também o processo.
