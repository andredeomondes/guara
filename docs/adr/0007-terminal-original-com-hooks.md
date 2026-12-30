# 0007: terminal original em cada tarefa, supervisionado por hooks

**Situação:** aceita, depende da prova do terminal
**Data:** 29/12/2026

## Problema

A pessoa quer ver e usar o Claude Code e o Codex de verdade. O Guará precisa saber o que acontece lá dentro para testar, revisar e segurar o agente.

## Decisão

Cada tarefa abre o programa original em um terminal do sistema. O Guará recebe os avisos pelos hooks que os dois já oferecem e, por eles, libera ou barra uma ação e manda o agente continuar quando o teste falha.

O que decide a aprovação não depende do agente: o próprio Guará roda os testes e abre o PR.

## O que ficou de fora

- **Conversa por trás, em dados** (`claude -p` e `codex app-server`): mais fácil de controlar, mas perde comandos e a cara do programa original. Era o plano até 29/12/2026. Continua valendo para a revisão, em que ninguém digita.
- **Ler o texto da tela:** quebra a cada mudança visual.

## Consequências

- Um hook que falha precisa barrar, não liberar. Esse não é o padrão do Claude Code.
- O Codex só roda hooks novos depois que a pessoa confia neles. Isso vira um passo do primeiro uso.
- Hook não é cofre: um comando disfarçado pode escapar. O limite real vem das permissões e do sandbox de cada programa.
- Se um deles mudar os hooks, a supervisão quebra até a correção. O diagnóstico compara com a versão testada.
- Depende da prova descrita em [specs/mvp.md](../specs/mvp.md#antes-de-tudo-a-prova). Se ela falhar, esta decisão volta para a mesa.
