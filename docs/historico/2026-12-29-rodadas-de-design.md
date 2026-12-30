# Rodadas de design, 29/12/2026

> Registro de como as telas nasceram. Não é atualizado, e uma rodada pode ter trocado o que a anterior decidiu. O que vale hoje está em [design.md](../produto/design.md), [telas.md](../produto/telas.md) e [decisoes.md](../produto/decisoes.md).

## Jornada 1: criar ou abrir um projeto ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| A primeira tela é "por onde começar". A checagem só aparece se faltar algo | Quem já tem tudo não perde tempo |
| O mínimo é Git e uma IA. O GitHub é pedido no primeiro PR | Ninguém trava na porta |
| Do zero, a ideia vem primeiro. O Guará propõe nome, pasta e base | Iniciante não sabe escolher a base |
| Em pasta existente, o Guará só lê depois do "confio". Cria `.guara/` só com aceite | Não mexe no projeto sem avisar |

| Tela | Objetivo | Mostra | Ações | Estados |
|---|---|---|---|---|
| T01 Primeiro uso | Resolver o que falta | Git, Claude e Codex, com o que fazer em cada um | Entrar, checar de novo, continuar | Tudo certo (não aparece), falta Git, nenhuma IA, login falhou |
| T03 Novo projeto | Ir da ideia ao projeto | Campo da ideia e, depois, nome, pasta e base propostos | Trocar qualquer item, criar | Vazio, pensando, proposta, pasta já existe, erro ao criar |
| T04 Confiar nesta pasta? | Evitar rodar código de estranhos | Caminho, origem e o que fica bloqueado até confiar | Confiar, abrir só para ler, cancelar | Pasta nova, já confiada |
| T33 Pasta aberta | Conferir se o Guará entendeu | Tecnologia, comando de teste e regras que já existem | Corrigir, aceitar `.guara/`, seguir sem criar | Lendo, encontrado, não reconhecido, sem Git, mudanças não salvas |

Falta decidir: o que fazer com pasta sem Git, mudanças não salvas e login que falha.

## Rodada 2: decisões gerais ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| Aprovar o design só quando a tarefa cria ou muda uma tela | Tarefa de backend não para à toa |
| Skills, agentes e MCPs em uma biblioteca só, instalados por projeto, com permissões à vista | Uma busca só, como as extensões do VS Code |
| Dá para assumir o terminal de um agente. Ele pausa e volta depois | Os dois nunca mexem juntos |
| CI/CD e infra: o Guará escreve os arquivos, a pessoa aprova e outro serviço roda | O projeto funciona sem o Guará |
| Tudo roda no computador da pessoa e o código é aberto | Sem servidor nosso, sem conta no Guará |
| A IA pode montar e ajustar o time de agentes, explicando cada escolha | Iniciante não começa de uma tela vazia |
| Perfis separados, como Empresa e Pessoal, com contas, memória e gastos próprios | O código da empresa não vai para a conta pessoal |

**Perfis:** cada perfil usa uma pasta própria para o login, com `CLAUDE_CONFIG_DIR` no Claude Code e `CODEX_HOME` no Codex. O Guará não copia nem lê senhas. Falta testar no Windows. Trocar de perfil serve para separar trabalho e vida pessoal, não para fugir do limite do plano.

- LangGraph e LangChain não entram no motor, que é em Rust. Entram como tipo de projeto, com o grafo visível na segunda fase (T65).
- Aparelhos: o que vale para todos vai pelo Git. Continuar uma tarefa em outro computador fica para depois (T64).

## Rodada 3: contas, modelos e quadro livre ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| Dois perfis podem rodar juntos, mas nunca duas contas no mesmo projeto | Não mistura empresa e pessoal |
| Limite do plano acabou: avisar, salvar e oferecer esperar ou usar a outra IA | O Guará nunca troca de conta sozinho |
| Claude e Codex rodam pelo programa instalado e pelo login da pessoa | Usa o plano, sem chave de API. A chave é opcional |
| Harness, QA, Git e CI começam de modelos, e a versão da pessoa fica no projeto | Pronto para iniciante, livre para quem sabe |
| O canvas tem dois modos: Fluxo, que se organiza sozinho, e Livre, com quadros ligados | O Livre traz o melhor do Maestri, com loop que tem limite de voltas e de gasto |

**Como fala com as IAs:** Claude Code por `claude -p`, em `stream-json`. Codex por `codex app-server`. Em 30/10/2026, a Anthropic informava que `claude -p` com login do plano gasta do limite do plano ([fonte](https://support.claude.com/en/articles/15036540-use-the-claude-agent-sdk-with-your-claude-plan)). Essa regra já mudou de rumo em 2026, então precisa ser conferida a cada versão.

## Rodada 4: tela mexível, ajudante e memória ✅

Fechada em 29/12/2026. O André respondeu "pode usar".

| Proposta | Motivo |
|---|---|
| Terminais: 1, 2 ou vários. Arrastar, dividir, mudar o tamanho e desfazer. O arranjo fica salvo por projeto | Cada tarefa pede uma tela diferente |
| Tudo muda de lugar, menos a aprovação, os avisos e a barra de uso | O que protege a pessoa precisa estar sempre no mesmo lugar |
| Só quem escreve ganha worktree. Revisor, conselho e planejador leem a cópia que já existe | O cache do Claude Code vale por pasta. Cada cópia nova começa sem cache e ocupa disco |
| Soltar uma cópia na main abre a conferência. Nunca junta direto | Um arrasto errado não pode mudar a main |
| Nomes mudam só na aparência. Pasta, comando e arquivo mantêm o nome técnico | Nada quebra, e a ajuda continua fazendo sentido |
| Guarazinho: comando pronto primeiro, IA leve só se precisar, tudo com desfazer | Ajuda sem gastar em pedido simples |
| Guarazinho não muda permissão, conta, limite de gasto nem regra de aprovação | O ajudante não pode abrir a própria porta |
| Memória em arquivos Markdown no Git, com busca no SQLite. Sem mem0 na primeira versão | Um teste de terceiros mediu cerca de 12,4 mil tokens por gravação no mem0 aberto |
| Cada decisão tem uma chave, e a nova substitui a antiga | Evita lembrar o que já não vale |
| Gravar só no fim da tarefa, pela própria conversa, e pedir aprovação | Uma gravação por tarefa, com o cache ainda quente |
| Não trocar de modelo no meio da tarefa | Cada modelo tem o próprio cache |
| Terminais (T37), até 10, entra na primeira entrega e o quadro livre (T66) vai para depois | Terminal é uso diário. O quadro livre é o mais caro de fazer |

Fontes: [cache do Claude Code](https://code.claude.com/docs/en/prompt-caching), [teste do mem0](https://upstash.com/kb/mem0-explained).

**Marca:** nome desenhado a partir da Satoshi Bold, em curvas, com acento em pixels. Arquivos em [marca/](../marca/). O Guarazinho em pixels é provisório.

## Rodada 5: movimento, som e cor ✅

Pedido do André em 29/12/2026. A referência é a prancha "Movimento e som", no canvas de design.

| Regra | Valor |
|---|---|
| Laranja | Um só, `#FF8547`. A luz do fundo é o mesmo tom, mais escuro |
| Entrar | Ease out `0.22, 1, 0.36, 1`, 600 ms |
| Sair | Ease in `0.55, 0, 1, 0.45`, 170 ms |
| Ir e voltar | Ease in-out `0.65, 0, 0.35, 1`, 700 ms |
| Mola | Bounce leve `0.34, 1.56, 0.64, 1`, só no que a pessoa tocou |
| Motion blur | Só em movimento rápido, na direção dele. Parado, tudo nítido |
| Loop | Só no Guarazinho, no agente trabalhando, no caminho ativo e na luz do fundo |
| Som | Curto e baixo, só em resposta à pessoa. Dá para desligar |
| Menos movimento | Se o sistema pede, nada se mexe |

- **Guarazinho:** pop-up em cima de qualquer tela. Sabe em que tela a pessoa está, voa até o botão certo e, em ação segura, clica por ela. Nunca aprova, junta ou publica.
- **Terminal:** recolher vira uma faixa no mesmo lugar, ampliar ocupa tudo, "Todos" mostra cada agente, e tirar da tela não para o agente.
- **Arrastar:** o terminal inteiro segue o mouse e os outros abrem espaço antes de soltar. A cópia, em Worktrees, também.
- **Espiar:** parar o mouse em um agente, em qualquer tela, mostra o terminal dele ao vivo, seguindo o mouse. Só leitura.
- **Rolagem:** a barra do Windows nunca aparece. Nos blocos, uma linha fina e escura surge com o mouse em cima.
- **Menu lateral:** só ícones. Abre quando o mouse passa e fecha sozinho. `Ctrl B` deixa fixo.
- **Guarazinho:** mora no canto inferior direito, em cima da barra de uso, sem cobrir a tela.

## Rodada 6: conselho com o Codex ✅

Feito em 29/12/2026, em duas rodadas, com o Codex lendo os documentos sem alterar nada. As telas e os cortes seguem o pedido do André de decidir o que falta.

| Tema | Decisão |
|---|---|
| Diário da tarefa | Gravado o tempo todo, no computador, sem IA e sem senhas |
| Validade da memória | Arquivo ligado mudou: a decisão fica "em dúvida". Só uma pessoa muda o que vale |
| Guarazinho | Na primeira entrega, só com comandos locais |
| Índice do código | Mapa mínimo de nomes e linhas já na primeira entrega. Ligações entre funções ficam para depois |
| Economia de tokens | Nada vem ligado sem medir com e sem, no próprio projeto |
| Ordem | Primeiro a prova por linha de comando. Terminal e diff no Tauri na mesma entrega |
| O que a IA vai ler | Tela própria (T76), com origem, peso e corte item por item |

**Prova da ideia:** abrir um repositório, criar a cópia, o Claude escreve, os testes rodam, o Codex revisa com o contexto certo, a pessoa aprova, a decisão é guardada e a tarefa seguinte a aproveita. Medir em 10 tarefas reais contra o uso direto dos programas.

**Onde discordamos:** o Codex queria cortar o Guarazinho e começar só pela linha de comando. Aceitou o ajudante sem IA. A linha de comando ficou primeiro.

## Rodada 7: navegação ✅

Feita em 29/12/2026, em duas rodadas com o Codex. O menu tinha 13 ícones sem nome e misturava critérios.

| Ponto | Codex queria | Claude queria | Ficou |
|---|---|---|---|
| Destinos | 5 e Configurações | Separar Trabalho de Projeto | 7, em dois blocos |
| Abas em Trabalho | 7 | No máximo 5 | 5, e o resto em "Mais" |
| "Mais" de Trabalho | Dividir por assunto | Lista simples | Três títulos |
| Nomes | Sempre visíveis | Igual | Sempre visíveis |
| Caminho no topo | Projeto, área e tela | Sem caminho longo | Só projeto e abas |

A tabela completa está em [design.md](../produto/design.md#navegação).

## Rodada 8: tudo da tarefa em uma tela ✅

Feita em 29/12/2026. O André achou o Guará menos direto que o Orca. A tela Agora (T78) virou a primeira aba de Trabalho.

| Decisão | Motivo |
|---|---|
| Lista fixa de tarefas, com "Precisa de você" no alto | Trocar de tarefa com um clique ou com as setas |
| Terminal, mudanças, testes e aprovação juntos | Ninguém passa por três telas para aprovar |
| Depois de aprovar, abre a próxima que espera por você | O trabalho segue sozinho |
| Só libera aprovar com testes e revisão prontos | Rapidez sem perder a conferência |
| Tarefas do menu, do Início e do quadro abrem nela | Um lugar só |
| Cópias e Conselho foram para o "Mais" de Trabalho | Cada tarefa já tem a própria cópia. O conselho é para dúvida difícil |

Isso muda parte do que foi combinado com o Codex na rodada 7. Ele ainda não revisou esta rodada.

## Rodada 9: visual liso, como Orca e Octo ✅

Pedido do André em 29/12/2026, com Orca, Octo e Kern como referência. Copiamos o jeito de organizar, não a marca.

| Decisão | De onde veio |
|---|---|
| Menu único de 244 px com navegação e lista de agentes por estado, em todas as telas | Orca e Octo |
| Painéis colados, separados por linha fina. Sem vidro e sem sombra | Os três |
| Letra de 13 a 14 px, botão de 32 px, canto de 7 a 10 px | Os três |
| Agora abre até três tarefas lado a lado | Orca |
| Caixa de pedido com o modelo, e a branch embaixo | Orca |
| Uma cor de destaque: "Nova tarefa" em laranja | Octo usa turquesa, nós usamos laranja |
| Nada de letra de máquina em tudo, como no Kern | Cansa para ler. Só em código, terminal e branch |
| Fica nosso: lobo no Início, Guarazinho no vidro, aprovação com testes e revisão | Guará |

O menu vem aberto. Ctrl+B ou um clique na borda recolhe para 44 px, e passar o mouse abre por cima. Isso troca a decisão da rodada 7, de menu só com ícones.

## Rodada 10: app próprio, do zero, em Rust ✅

O André decidiu em 29/12/2026: o Guará é um app próprio, feito do zero em Rust, com mais recursos e mais personalização que o Orca. Não é plugin nem cópia do código dele. Por enquanto, só design e mapa.

Do Orca, depois da auditoria em [orca.md](../pesquisa/orca.md):

| O que entrou | Tela |
|---|---|
| Terminal, arquivo e prévia na mesma fileira de abas | T78 |
| Painel direito com Aprovar, Git, Arquivos e Sessões | T79 |
| Achar e retomar conversas antigas do Claude e do Codex | T79 |
| Nova tarefa a partir de ideia, issue, PR ou branch | T80 |

Do [agentic-dev-stack](https://github.com/Gildaciolopes/agentic-dev-stack), licença MIT:

| Ideia | Decisão | Motivo |
|---|---|---|
| Modelo caro decide, barato executa | Entra, T82 | É a maior economia possível sem perder qualidade |
| Regra que bloqueia, em vez de texto | Entra, T82 | Texto a IA esquece |
| Subir de modelo levando só o erro | Entra, T82 | Não paga pela conversa toda de novo |
| Diagnóstico, versões testadas e desfazer | Entra, T83 | O app mexe no computador da pessoa |
| Resumo com 3 prioridades | Entra, T84 | Montado por código, sem gastar tokens |
| Plano que marca o que pode rodar junto | Já existe, T05 e T07 | O fluxo mostra as partes em paralelo |
| Comprimir a saída do terminal (RTK) | Só medindo antes | Os 20% são de uma pessoa só, segundo o próprio autor |
| Respostas curtas (caveman) | Só medindo antes | Testado com 4 textos |
| Modelos grátis | Fora, por enquanto | Quebram toda hora, e no Windows não há isolamento que impeça ler senhas |
| Bot sempre ligado no Discord ou Telegram (Hermes) | Fora, por enquanto | Os bots do Guará já cobrem, sem abrir outra porta |

Personalizar (T81) muda cor, tamanho, menu, painéis e layouts. A aba Aprovar não pode ser escondida.

## Rodada 11: MVP e o que fazer quando dá errado ✅

Feita em 29/12/2026. O André fechou o MVP em 14 telas e painéis. A prancha "Quando algo dá errado" mostra os casos.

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
- O Guará nunca passa para a outra IA sozinho.
- Os números (3 tentativas, 5 minutos e 7 dias) são ponto de partida e podem mudar com o uso.
- Para trazer de volta, o Guará guarda a branch e as mudanças sem commit antes de apagar a cópia.

## Rodada 12: esteira dentro de Nova tarefa ✅

Feita em 29/12/2026, em entrevista com o André. Ainda não está desenhada.

| Tela | O que muda |
|---|---|
| T80 Nova tarefa | Mostra a esteira sugerida e o tamanho. Troca modelo e skills, liga ou desliga passos e salva em Minhas esteiras |
| T78 Agora | O terminal é o programa original. Ao lado do modelo fica o modo |
| T01 Primeiro uso | Ganha um passo: autorizar os hooks |
| T31 Ajustes | Ganha o modo padrão do projeto |

Continuam 14 telas no MVP. Os detalhes estão em [esteiras.md](../arquitetura/esteiras.md).

## Notas por funcionalidade

Valor e risco de 0 a 10. São opinião, não medida. Risco alto pede cuidado.

| Funcionalidade | Valor (Codex) | Valor (Claude) | Risco (Codex) | Está bom? |
|---|---:|---:|---:|---|
| Worktrees | 10 | 10 | 7 | Sim. É a base de tudo |
| Terminais | 10 | 9 | 6 | Sim. Limite de 10 |
| Histórico entre IAs | 10 | 10 | 8 | Sim. É o maior diferencial. Provar primeiro |
| Memória | 10 | 9 | 7 | Sim, com validade e diário |
| Canvas de fluxo | 9 | 8 | 8 | Sim, com poucos blocos |
| Economia de tokens | 9 | 8 | 8 | Só com medida |
| RAG e evals | 9 | 7 | 8 | Segunda fase |
| Biblioteca de skills | 8 | 8 | 7 | Sim, com permissões à vista |
| CI/CD | 8 | 7 | 8 | Começar só pelo arquivo do CI |
| Conselho | 7 | 6 | 5 | Só em decisão difícil |
| Guarazinho | 6 | 7 | 7 | Sim, sem IA no começo |
| Quadro livre | 6 | 6 | 9 | Bonito, mas depois |
| Equipe | 6 | 5 | 9 | Depois |
| Bots | 5 | 6 | 9 | Depois |
| Infra | 5 | 4 | 10 | Por último |
