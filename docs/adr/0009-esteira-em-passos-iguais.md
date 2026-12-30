# 0009: esteira feita de passos com a mesma forma

**Situação:** aceita
**Data:** 29/12/2026

## Problema

Cada tarefa pede um caminho diferente. Programar cada caminho como uma função deixaria o app rígido. Deixar a IA decidir tudo deixaria o resultado imprevisível.

## Decisão

O caminho de uma tarefa é uma esteira: uma lista de passos guardada em arquivo. Todo passo responde às mesmas cinco perguntas: quem faz, o que recebe, quando está pronto, o que fazer se falhar e qual o limite. O código anda pela esteira. A IA só trabalha dentro do passo.

O tamanho da tarefa escolhe o caminho. O Guará sugere e a pessoa troca. Os detalhes estão em [esteiras.md](../arquitetura/esteiras.md).

## O que ficou de fora

- **Um caminho único para tudo:** uma mudança de texto pagaria pelo processo de um login.
- **Um agente chefe que decide os próximos passos:** flexível, mas caro e difícil de repetir.

## Consequências

- Conselho, infra, projeto do zero e outras IAs viram esteiras ou passos, não partes novas do motor.
- Um passo recebe um resumo do anterior, nunca a conversa inteira.
- Modelo pronto não se altera: a pessoa duplica e salva a sua versão.
- Esteira de outra pessoa pode rodar comandos. Importar exige mostrar antes o que ela pode fazer.
