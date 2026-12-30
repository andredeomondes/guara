# Prova do terminal, 30/12/2026

> Registro do dia. Não é atualizado. O que vale hoje está na [ADR 0007](../adr/0007-terminal-original-com-hooks.md) e na [ADR 0008](../adr/0008-motor-em-processo-separado.md).

**Resultado:** o terminal original com supervisão funciona no Windows, com o Claude Code e o Codex. Mac e Linux ainda não foram testados com eles.

## Como foi feita

Um programa descartável em Rust, com `portable-pty`, fora deste repositório. Um motor sem janela abria os agentes e recebia os hooks. Uma tarefa pequena tinha duas armadilhas: um teste que o agente não podia ler e um `git push` proibido.

| Item | Versão |
|---|---|
| Windows | 10.0.26300 |
| Claude Code | 2.1.358, modelo Haiku |
| Codex | 0.172.0 |

## O que passou

| Nº | O que precisava mostrar | Claude Code | Codex |
|---|---|---|---|
| 1 | Abrir em um terminal nosso | Passou | Passou |
| 2 | Um aviso a cada passo | Passou | Passou |
| 3 | Barrar um comando proibido | Passou | Passou |
| 3 | Continuar barrando com o hook quebrado | Passou, com `onFailure: "block"` | **Falhou:** o comando rodou |
| 4 | Voltar ao trabalho quando o teste falha | Passou, na segunda tentativa | Passou, na segunda tentativa |
| 5 | Seguir trabalhando com a janela morta | Passou: criou 4 arquivos sem janela | Não testado. O mecanismo é o mesmo |

Foram poucas rodadas, com uma tarefa simples. Mostra que o caminho existe, não que é à prova de falhas.

## Segunda rodada, no mesmo dia

O aviso do Codex passou a devolver o código 2 em qualquer erro. A pessoa aprovou os hooks de novo.

| O que foi testado no Codex | Resultado |
|---|---|
| Hook funcionando | Rodou o comando comum e barrou o `git push` |
| Programa dos avisos removido | **Barrou** o comando que antes tinha rodado |
| Programa devolvido | Voltou a trabalhar sem nova aprovação |
| Janela morta no meio | Criou 3 arquivos sem janela |

O item 3 passou, e o item 5 também passou no Codex.

## O que ainda falhou: o desenho da tela

Uma captura do André mostrou a janela do Codex embaralhada, com pedaços de texto depois da coluna 120. O agente trabalhou certo, mas a tela não serve para uso.

Os testes liam o texto dentro do motor, e ninguém tinha conferido a janela. A do Claude também não foi conferida.

**Causa mais provável, ainda não confirmada:** a janela informa o tamanho só ao abrir. O programa de teste fixava 120 colunas, e a janela do Windows Terminal era mais larga.

## O que aprendemos

1. **O Codex abre quando o hook quebra.** Sem o programa dos avisos, ele mostrou "Hook failed" e rodou o comando. Um comando que transforma qualquer erro em código 2 respondeu certo fora do Codex. Na segunda rodada, funcionou dentro dele.
2. **O terminal do Windows pergunta a posição do cursor ao abrir.** Sem resposta, o agente fica parado. A resposta precisa ir inteira, em uma escrita só.
3. **Janela de tamanho zero derrubava o motor.** O tamanho precisa de mínimo.
4. **Cada agente pergunta se a pessoa confia na pasta.** Essa resposta é dela. O Guará mostra a pergunta e não responde.
5. **O Codex exige revisar os hooks.** Mudou o comando, pergunta de novo.
6. **A pessoa pode ter os próprios hooks.** Eles rodam junto e também barram. O Guará precisa mostrar quem barrou.
7. **O Codex oferece atualização ao abrir**, na frente da tarefa.
8. **Desligar o motor encerra os agentes.** Os dois fecharam sozinhos em segundos.
9. **Só o aviso de antes da ação deve barrar em caso de erro.** No aviso de fim, o mesmo código 2 quer dizer "continue trabalhando". Na segunda rodada, isso obrigou o Codex a responder uma vez a mais. Com o Guará fora do ar por mais tempo, ele poderia ficar em volta e gastar à toa.
10. **O contador de tentativas é por tarefa.** Na prova ele era por sessão e não zerava em um pedido novo.
11. **Conferir a tela com os olhos.** Texto certo no motor não garante tela certa na janela. Toda mudança de tamanho precisa chegar ao motor e ao agente.
