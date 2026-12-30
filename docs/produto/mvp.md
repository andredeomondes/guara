# MVP

**Situação:** aceito. A prova do terminal passou no Windows. Faltam Mac e Linux.
**Data:** 29/12/2026

São 19 [requisitos](requisitos.md) e [14 telas e painéis](telas.md). O formato vem da skill `to-spec`, do Matt Pocock. Os nomes seguem o [glossário](../../GLOSSARY.md).

**Fica pronto quando** a equipe usar o Guará por uma semana para construir o próprio Guará, sem voltar para outro app.

**Duas diferenças que não saem**, para ele não virar um Orca menor: uma IA faz e a outra revisa, e a memória é a mesma para o Claude e o Codex.

## Antes de tudo: a prova

Um programa pequeno e descartável, fora deste repositório. Se um item falhar, a [ADR 0007](../adr/0007-terminal-original-com-hooks.md) volta para a mesa antes de existir código de verdade.

| Nº | Precisa mostrar | Windows | Mac | Linux |
|---|---|---|---|---|
| 1 | Claude Code e Codex abrem e funcionam em um terminal nosso | Sim | | |
| 2 | Cada passo do agente gera um aviso para o Guará | Sim | | |
| 3 | Um comando proibido é barrado, também quando o hook falha | Claude: sim. Codex: só com o hook funcionando | | |
| 4 | Com teste falhando, o agente recebe o erro e continua | Sim | | |
| 5 | A janela fecha, abre de novo, e o agente ainda está trabalhando | Claude: sim. Codex: não testado | | |

Falta refazer o item 3 no Codex com a correção. O registro está em [2026-12-30-prova-do-terminal.md](../historico/2026-12-30-prova-do-terminal.md).

## Problema

Quem programa com IA abre vários agentes, perde a conta do que cada um faz, revisa tudo na mão e descobre tarde que o teste não passava. Cada IA esquece o que a outra decidiu. Quem está começando não sabe que caminho seguir. Quem já sabe não consegue montar o próprio.

## Solução

Um app no computador da pessoa. Ela escreve o que quer, e o Guará escolhe uma esteira, abre o agente original em uma cópia do projeto, roda os testes, pede a revisão da outra IA e só então mostra o botão de aprovar. O PR sai no nome da pessoa.

## Histórias

**Abrir um projeto**

1. Como pessoa nova, quero ver só o que falta instalar, para começar sem ler manual.
2. Como pessoa nova, quero autorizar os hooks uma vez, sabendo o que eles fazem.
3. Como dev, quero abrir uma pasta desconhecida sem rodar nada dela antes do meu "confio".
4. Como dev, quero corrigir o comando de teste que o Guará encontrou.

**Pedir**

5. Como vibe coder, quero escrever o pedido e receber uma esteira escolhida, com o motivo.
6. Como dev, quero trocar o tamanho da tarefa com um clique.
7. Como dev, quero trocar o modelo e as skills de um passo.
8. Como dev, quero ligar ou desligar um passo e salvar a esteira como minha.
9. Como engenheiro de IA, quero editar a esteira em arquivo e mandar pelo Git.
10. Como dev, quero escolher o modo de cada tarefa e um padrão para o projeto.
11. Como dev, quero começar por uma issue, um PR ou uma branch.

**Acompanhar**

12. Como dev, quero ver o terminal original de cada tarefa e digitar nele.
13. Como dev, quero até três tarefas ao mesmo tempo, sem uma mexer na outra.
14. Como dev, quero ver em um lugar só o que espera por mim.
15. Como dev, quero responder uma pergunta e ter a resposta guardada como decisão.
16. Como dev, quero parar um agente na hora sem perder o que ele fez.
17. Como dev, quero fechar a janela e receber um aviso quando precisarem de mim.
18. Como dev, quero ver o gasto e o limite do plano, marcados como medidos ou estimados.

**Quando dá errado**

19. Como dev, quero que o Guará pare na terceira falha do teste e me peça uma dica.
20. Como dev, quero passar a tarefa para a outra IA sem explicar tudo de novo.
21. Como dev, quero retomar cada tarefa depois que o computador desligar.
22. Como dev, quero saber a hora em que o limite do plano volta.
23. Como dev, quero descartar uma tarefa e trazê-la de volta em até 7 dias.

**Conferir e juntar**

24. Como dev, quero que o botão de aprovar só libere com testes e revisão prontos.
25. Como dev, quero que outra IA revise, para não confiar em quem escreveu.
26. Como dev com uma IA só, quero a revisão dela em conversa nova, marcada como mais fraca.
27. Como dev, quero comentar em uma linha e mandar o agente mudar.
28. Como dev, quero que o commit e o PR saiam no meu nome, sem nenhuma IA como autora.
29. Como dev, quero que nada chegue ao GitHub ou à `main` sem o meu sim.

**Lembrar**

30. Como dev, quero que o Claude saiba o que o Codex decidiu, e o contrário.
31. Como dev, quero aprovar cada decisão antes de ela valer para a equipe.
32. Como dev, quero que senha nunca entre na memória.

## Quando algo dá errado

| O que aconteceu | O que o Guará faz | O que a pessoa pode fazer |
|---|---|---|
| O teste não passa | Tenta 3 vezes e para | Dar uma dica, passar para a outra IA ou tentar mais 1 vez |
| O login venceu | Para no ponto em que estava | Entrar de novo no site oficial ou passar para a outra IA |
| O agente travou | Avisa depois de 5 minutos sem resposta | Reiniciar daqui ou passar para a outra IA |
| Caiu a internet | Espera e tenta de novo sozinho | Nada, ou tentar agora |
| O limite do plano acabou | Salva e mostra a hora em que volta | Esperar ou passar para a outra IA |
| O computador desligou | Mostra onde cada agente parou | Retomar um por um |
| A pessoa quer parar | Para na hora e guarda o que foi feito | Continuar, escrever algo ou descartar |
| A pessoa não gostou | Apaga a cópia só depois da confirmação | Desfazer na hora ou trazer de volta em até 7 dias |

- Nada disso cria tela nova. Tudo aparece na Agora (T78), no lugar das perguntas.
- O Guará não passa para a outra IA sozinho. Depois do MVP, a pessoa pode ligar isso para quando o limite do plano acabar.
- Os números (3 tentativas, 5 minutos e 7 dias) são ponto de partida e podem mudar com o uso.
- Para trazer de volta, o Guará guarda a branch e as mudanças sem commit antes de apagar a cópia.

## Decisões de implementação

- Três peças: a janela, o motor em processo separado e a linha de comando. As duas pontas falam com o mesmo motor.
- O motor é dono dos terminais, dos hooks, dos testes, das cópias e do banco.
- O estado de uma tarefa sai dos eventos gravados. A janela nunca guarda estado próprio.
- Quem escreve ganha uma cópia. Quem revisa lê a cópia que já existe.
- A esteira é um arquivo em `.guara/`, com os cinco campos de cada passo.
- Os testes rodam pelo motor, como processo comum. O agente não informa o resultado.
- Um hook sem resposta barra a ação.
- Resultados por tarefa são gravados desde o primeiro dia: tentativas, tempo, custo, versão da esteira e aprovação de primeira.

## Decisões de teste

- **Um ponto de teste principal: o motor.** O teste manda um pedido, como a janela faria, e confere os eventos que saem. Nada de testar função interna.
- No lugar do Claude e do Codex entra um **agente falso**: um programa que imprime texto e chama os hooks de verdade. Assim o teste não gasta plano nem depende da internet.
- Um segundo ponto, menor, confere os hooks com os programas de verdade. Roda na mão, antes de cada versão.
- Um bom teste diz "o teste falhou três vezes, então a tarefa espera pela pessoa", não "a função X foi chamada".
- Tudo roda em Windows, Mac e Linux em cada PR.

❓ Os dois pontos de teste são uma proposta. A equipe fecha antes de escrever código.

## Fora do MVP

Projeto do zero, editor visual de esteiras, importar esteira, outras IAs, conselho, automação, infra, CI gerado, painel de custo, quadro de tarefas e Guarazinho. A ordem está em [roteiro.md](roteiro.md).

## Observações

- As 14 telas estão em [telas.md](telas.md). A esteira entra dentro de Nova tarefa (T80), sem tela nova.
- Na tarefa grande, a entrevista e a divisão acontecem no próprio terminal, com as skills. A tela Entrevista e plano (T05) vem depois.
- As issues 2 a 11 foram escritas antes da ADR 0007. As que falam em chamar o Claude e o Codex precisam ser revistas depois da prova.
