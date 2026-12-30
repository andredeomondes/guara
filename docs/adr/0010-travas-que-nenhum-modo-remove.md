# 0010: quatro travas que nenhum modo remove

**Situação:** aceita
**Data:** 29/12/2026

## Problema

A pessoa escolhe quanta liberdade o agente tem. Mesmo no modo mais livre, alguns erros não têm volta.

## Decisão

São três modos: Perguntar tudo, Livre na cópia (padrão) e Livre total. Em qualquer um, quatro coisas pedem o sim da pessoa:

1. Enviar ao GitHub ou juntar na `main`.
2. Ler senhas e arquivos como o `.env`.
3. Mexer fora da cópia da tarefa.
4. Passar do teto de gasto.

## O que ficou de fora

- **Livre total sem trava:** é o que alguns pedem, mas a cópia é só uma pasta. O agente alcança o resto do computador.

## Consequências

- Livre total avisa na primeira vez e vale só para aquela tarefa.
- Uma esteira, uma skill ou um texto da memória não pode remover uma trava.
- O agente roda com o usuário da pessoa, então a trava reduz o risco, mas não elimina.
