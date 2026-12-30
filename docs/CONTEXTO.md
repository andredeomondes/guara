# Contexto

A página para ler primeiro. Leva cinco minutos. Atualizada em 29/12/2026.

## O que é

O Guará é um app para programar com várias IAs ao mesmo tempo, sem perder o controle. Ele abre o Claude Code e o Codex que a pessoa já tem, cada um em uma cópia do projeto, e cuida do resto: testes, revisão, memória, limites e aprovação.

Roda no computador da pessoa. Não tem servidor nosso, nem conta no Guará.

## O problema

- Quem usa vários agentes perde a conta do que cada um faz.
- Cada IA esquece o que a outra decidiu.
- O agente diz "pronto", e o teste não passa.
- Quem está começando não sabe que caminho seguir. Quem já sabe não consegue montar o próprio.

## Para quem

| Pessoa | O que quer | O que o Guará dá |
|---|---|---|
| Vibe coder | Escrever o pedido e ver funcionando | Esteira pronta, com o motivo em uma frase |
| Programador | Rapidez sem perder a conferência | Terminal original, testes e revisão antes de aprovar |
| Engenheiro de IA | Montar o próprio jeito de trabalhar | Esteiras, agentes, modelos e skills editáveis em arquivo |

## Um exemplo

A pessoa escreve "filtro por data na agenda". O Guará sugere a esteira média. O Claude faz um plano curto e escreve o código em uma cópia. Os testes rodam, um falha, e o Claude corrige. O Codex revisa e aponta um caso esquecido. Com tudo verde, o botão Aprovar libera. A pessoa olha a mudança, aprova, e o PR sai no nome dela.

## As ideias que sustentam tudo

1. **O código anda pela esteira. A IA só trabalha dentro do passo.** Assim o resultado se repete.
2. **"Pronto" precisa de prova.** Quem roda o teste é o Guará, não o agente.
3. **Quem escreve não revisa.** De preferência, outra IA.
4. **A pessoa aprova o que não tem volta.** Quatro travas valem em qualquer modo.
5. **A memória é da equipe, não da IA.** Fica em Markdown, no Git.
6. **Nada fica ligado sem provar que ajuda.** Vale para skill, economia de tokens e agente novo.

## O que ele não é

- Não é uma cópia do Orca. Escolhemos o que importa, não igualamos tudo.
- Não é um editor de código completo.
- Não é um modelo de IA, nem revende acesso a um.
- Não é um cofre: a cópia separa arquivos, mas não isola o computador.

## Onde estamos

| Parte | Situação |
|---|---|
| Ideia, requisitos e decisões | Feitos, abertos a mudança |
| Telas | 84 desenhadas, 14 no MVP |
| Arquitetura | Definida no papel |
| Prova do terminal | A supervisão passou no Windows, com o Claude Code e o Codex. Faltam corrigir o desenho da tela e testar em Mac e Linux |
| Código | Não existe ainda |

## Como chegamos aqui

| Data | O que aconteceu |
|---|---|
| 24/12/2026 | Primeira versão da ideia, com um conselho entre Claude e Codex |
| 29/12/2026 | Telas desenhadas, em 12 rodadas |
| 29/12/2026 | Auditoria do Orca. Decisão de fazer um app próprio, do zero, em Rust |
| 29/12/2026 | MVP cortado de 26 para 14 telas |
| 29/12/2026 | Terminal original com hooks, motor separado e esteiras |
| 30/12/2026 | Projeto aberto ao público |
| 30/12/2026 | Prova do terminal no Windows |

Os registros estão em [historico/](historico/).
