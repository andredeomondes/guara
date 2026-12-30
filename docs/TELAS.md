# Guará: guia de telas

Levantamento de 24/12/2026, a partir dos sites, da documentação e das demonstrações dos apps. Não instalei os aplicativos, então telas internas não documentadas podem faltar. "Não encontrei" não significa que o recurso não exista.

## 1. O que cada app tem

### Maestri
- **Estrutura:** áreas de trabalho e espaços na lateral, canvas no centro.
- **Canvas:** terminais, notas, árvore de arquivos, navegador embutido (Portals), desenho e conexões entre agentes.
- **Barra flutuante:** seleção, terminal, nota, anexo, texto e desenho. Zoom e minimapa no canto.
- **Agentes:** conversa, compositor de prompts, papéis, grupos (Bands) e modo Maestro.
- **Outros:** busca (Batuta), rotinas, cópias isoladas (Floors), ambientes, controle remoto e assistente Ombro.

### Orca
- **Estrutura:** projetos e worktrees na lateral, abas e painéis divididos, uso no rodapé.
- **Agentes:** conversa ou terminal, histórico, orquestração e troca de contas.
- **Revisão:** diff com comentários, commit, envio, PR e checagens. Issues do GitHub, Linear e Jira.
- **Edição:** editor de código, markdown, visualizadores e arquivos.
- **Outros:** navegador com modo design, robôs, automações, plugins, caixa de avisos, celular, SSH e gerenciador de recursos.
- **Configurações:** geral, repositório, atalhos, limpeza e orquestração.

### Octo
- **Estrutura:** máquina, sessões e agentes na lateral. Visão em quadro, lista ou grade.
- **Quadro:** Precisa de você, Trabalhando, Pronto e Parado.
- **Cartão:** projeto, branch, atividade, subagentes, linhas alteradas, tempo, diff e "revisar e juntar".
- **Campo de tarefa:** pasta, agente, worktree e iniciar.
- **Outros:** orquestrador, corrida entre agentes, comparação, saída de testes, uso do plano e celular.

### Outras referências
- **Conductor:** aba de checagens com Git, CI, deploy, comentários e pendências que bloqueiam o merge.
- **Langfuse:** passos da execução, sessões, painéis de custo, conjuntos de teste, experimentos, laboratório de prompts e revisão humana.

## 2. Comparação

| Recurso | Maestri | Orca | Octo | Guará |
|---|---|---|---|---|
| Canvas com conexões | Sim | Não encontrei | Não encontrei | Sim |
| O desenho é o fluxo que executa, com limites | Não encontrei | Não encontrei | Não encontrei | Sim |
| Quadro por estado dos agentes | Não encontrei | Não encontrei | Sim | Sim |
| Conversa e terminal | Sim | Sim | Terminal | Sim |
| Diff com comentários ao agente | Não encontrei | Sim | Só o diff | Sim |
| Uso do plano | Não encontrei | Sim | Sim | Sim |
| Custo em dólar por etapa | Não encontrei | Não encontrei | Não encontrei | Sim |
| Entrevista e plano | Não encontrei | Não encontrei | Não encontrei | Sim |
| Recomenda time e skills com motivo | Não encontrei | Não encontrei | Não encontrei | Sim |
| Evals do produto criado | Não encontrei | Não encontrei | Não encontrei | Sim |
| Celular | Sim | Sim | Sim | Depois |
| Navegador embutido | Sim | Sim | Não encontrei | Depois |

## 3. Telas do Guará

84 no total: 14 no MVP (6 telas e 8 painéis ou diálogos), 40 em seguida, 22 na segunda fase e 8 depois.

Todas estão desenhadas no canvas, com cliques e arrastos de exemplo. O MVP foi fechado com o André em 29/12/2026 e troca a primeira entrega de 26, combinada antes com o Codex.

| Passo | Telas do MVP |
|---|---|
| Abrir | T01 Primeiro uso, T04 Confiar na pasta, T33 Pasta aberta |
| Pedir | T80 Nova tarefa |
| Acompanhar | T78 Agora, T12 Precisa de você |
| Conferir | T15 Mudanças, T16 Checagens |
| Juntar | T79 Git ao lado do terminal, T46 Juntar e apagar |
| Não perder nada | T38 Retomar, T77 Limite do plano |
| Base | T30 Memória, T31 Ajustes simples |

### Entrar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T01 | Tela | Primeiro uso: só aparece se faltar algo | MVP | Desenhada |
| T02 | Tela | Início: projetos e o que precisa de você | Em seguida | Desenhada |
| T03 | Tela | Novo projeto: da ideia à proposta | Em seguida | Desenhada |
| T04 | Diálogo | Confiar nesta pasta? | MVP | Desenhada |
| T33 | Tela | Pasta aberta: o que o Guará encontrou | MVP | Desenhada |
| T34 | Tela | Ajustes do projeto: comandos, regras e limites | Em seguida | Desenhada |

### Planejar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T05 | Tela | Entrevista e plano | Em seguida | Desenhada |
| T06 | Tela | Time recomendado e custo | Em seguida | Desenhada |
| T70 | Tela | Passo a passo para iniciantes | Segunda fase | Desenhada |
| T71 | Tela | Conselheiro: RAG, fluxo ou agente? | Segunda fase | Desenhada |
| T09 | Tela | Quadro de tarefas | Em seguida | Desenhada |
| T10 | Painel | Detalhe da tarefa e critérios de aceite | Em seguida | Desenhada |
| T35 | Diálogo | O plano mudou: o que fazer? | Em seguida | Desenhada |

### Trabalhar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T07 | Tela | Canvas do fluxo, ao vivo | Em seguida | Desenhada |
| T66 | Tela | Quadro livre: terminais, notas e loops ligados | Em seguida | Desenhada |
| T62 | Tela | Montar o time com ajuda da IA | Em seguida | Desenhada |
| T08 | Painel | Bloco selecionado: IA, modelo, skills e limites | Em seguida | Desenhada |
| T11 | Tela | Conversa e terminal do agente | Em seguida | Desenhada |
| T12 | Painel | Precisa de você: perguntas e aprovações | MVP | Desenhada |
| T36 | Tela | Worktrees: arrastar agentes e juntar na main | Em seguida | Desenhada |
| T37 | Tela | Terminais: arrastar, dividir e guardar o arranjo | Em seguida | Desenhada |
| T38 | Diálogo | Retomar depois de uma queda | MVP | Desenhada |
| T14 | Diálogo | Busca e comandos (Ctrl+K) | Em seguida | Desenhada |
| T75 | Tela | Projeto: arquivos, explicação e mapa | Em seguida | Desenhada |
| T39 | Tela | Editor de código com o agente ao lado | Segunda fase | Desenhada |
| T40 | Tela | Prévia do app, apontando o que mudar | Segunda fase | Desenhada |
| T13 | Tela | Conselho: debate entre as IAs | Segunda fase | Desenhada |
| T65 | Tela | Grafo de um projeto feito com LangGraph | Segunda fase | Desenhada |
| T41 | Tela | Corrida: a mesma tarefa em duas IAs | Depois | Desenhada |

### Design

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T42 | Tela | Aprovar o design antes do código | Segunda fase | Desenhada |
| T43 | Tela | Conectar Claude Design, Figma ou Paper | Segunda fase | Desenhada |
| T44 | Tela | Estilo do projeto: cores, letras e peças | Segunda fase | Desenhada |

### Revisar e juntar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T15 | Tela | Mudanças com comentários para o agente | MVP | Desenhada |
| T16 | Painel | Checagens antes de aprovar | MVP | Desenhada |
| T45 | Tela | Resolver conflito entre dois agentes | Em seguida | Desenhada |
| T46 | Diálogo | Juntar e apagar o worktree | MVP | Desenhada |
| T17 | Tela | Repositório: PRs, issues e CI | Segunda fase | Desenhada |

### Entregar

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T47 | Tela | Montar o CI: escolher as checagens | Em seguida | Desenhada |
| T48 | Tela | CI/CD em blocos, do teste ao deploy | Segunda fase | Desenhada |
| T49 | Painel | CI falhou: mandar um agente corrigir | Segunda fase | Desenhada |
| T18 | Tela | Deploy, ambientes e rollback | Segunda fase | Desenhada |
| T50 | Tela | Variáveis e segredos por ambiente | Segunda fase | Desenhada |
| T51 | Tela | Infra: serviços, banco, domínio e custo | Depois | Desenhada |

### Histórico e memória

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T52 | Tela | Histórico compartilhado e troca de IA | Em seguida | Desenhada |
| T30 | Tela | Memória: decisões, diário e índice | MVP | Desenhada |
| T76 | Tela | O que a IA vai ler, com peso e corte | Em seguida | Desenhada |

### Qualidade e custo

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T19 | Tela | Custo e qualidade | Em seguida | Desenhada |
| T53 | Tela | Economia de tokens | Em seguida | Desenhada |
| T20 | Tela | Execução passo a passo | Em seguida | Desenhada |
| T69 | Tela | Plano de testes (QA) | Em seguida | Desenhada |
| T72 | Tela | Uso do app criado: passos e erros | Segunda fase | Desenhada |
| T21 | Tela | Evals: casos e resultados | Em seguida | Desenhada |
| T22 | Tela | Laboratório RAG | Segunda fase | Desenhada |
| T23 | Tela | Segurança: achados e correções | Segunda fase | Desenhada |
| T24 | Tela | Teste de carga | Segunda fase | Desenhada |

### Biblioteca

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T25 | Tela | Skills: sugeridas, oficiais e comunidade | Em seguida | Desenhada |
| T54 | Tela | Página da skill: origem, licença e permissões | Em seguida | Desenhada |
| T26 | Tela | Agentes: os prontos e os seus | Em seguida | Desenhada |
| T55 | Tela | Criar agente: papel, modelo, skills e limites | Em seguida | Desenhada |
| T27 | Tela | MCPs e permissão por ferramenta | Segunda fase | Desenhada |
| T67 | Tela | Modelos prontos: harness, QA, Git e CI | Em seguida | Desenhada |
| T68 | Tela | Regras de Git do projeto | Em seguida | Desenhada |
| T56 | Tela | Meus fluxos e times salvos | Segunda fase | Desenhada |
| T28 | Tela | Bases prontas | Depois | Desenhada |
| T29 | Tela | Criar skill ou MCP | Depois | Desenhada |

### Bots e equipe

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T57 | Tela | Bots: pedidos e regras | Depois | Desenhada |
| T58 | Tela | Criar bot: quando começa e o que pode | Depois | Desenhada |
| T59 | Tela | Equipe: quem muda, aprova e publica | Depois | Desenhada |

### Aplicativo

| Código | Tipo | Tela | Fase | Desenho |
|---|---|---|---|---|
| T31 | Tela | Ajustes: contas, limites e aparência | MVP | Desenhada |
| T63 | Tela | Perfis e contas: empresa e pessoal | Em seguida | Desenhada |
| T64 | Tela | Seus aparelhos: continuar de outro lugar | Depois | Desenhada |
| T60 | Tela | Privacidade: o que sai do computador | Em seguida | Desenhada |
| T61 | Painel | Avisos e menu ao lado do relógio | Em seguida | Desenhada |
| T74 | Painel | Guarazinho: ajuda em cima de qualquer tela | Em seguida | Desenhada |
| T77 | Diálogo | O limite do plano acabou | MVP | Desenhada |
| T78 | Tela | Agora: abas misturadas, terminal, mudanças e aprovação juntos | MVP | Desenhada |
| T79 | Painel | Git, arquivos e conversas antigas ao lado do terminal | MVP | Desenhada |
| T80 | Diálogo | Nova tarefa em uma janela só | MVP | Desenhada |
| T81 | Tela | Personalizar: cor, tamanho, menu e layouts, com prévia | Em seguida | Desenhada |
| T82 | Tela | Quem faz o quê: a IA certa para cada trabalho | Em seguida | Desenhada |
| T83 | Tela | Diagnóstico: o que falta, o que mudou e como desfazer | Em seguida | Desenhada |
| T84 | Tela | Resumo do dia: 3 prioridades | Segunda fase | Desenhada |
| T73 | Painel | Relatar problema e exportar seus dados | Segunda fase | Desenhada |
| T32 | Diálogo | Atualização e novidades | Em seguida | Desenhada |

## 4. Navegação

Fechada em 29/12/2026, em conselho com o Codex. Ajustada no mesmo dia, a pedido do André, para o dia a dia ficar simples como no Orca. São 7 destinos, com no máximo 5 abas cada. O menu mostra só Início, Trabalho, Projeto e Ajustes. Entrega, Qualidade e Biblioteca abrem no "Mais" do menu, que fica como a pessoa deixar. O resto fica em um botão "Mais", sempre visível.

| Bloco | Destino | Abas | Mais |
|---|---|---|---|
| Projeto atual | Início | Início, Resumo do dia | nada |
| Projeto atual | Trabalho | Agora, Fluxo, Tarefas, Terminais | Planejamento: Planejar, Montar o time, Quem faz o quê, Conselho, Corrida, Que tipo de IA?; Fluxos: Quadro livre, Fluxos salvos, Grafo LangGraph; Execução e Git: Cópias, Conversa do agente, Execução passo a passo, Conflitos, Regras do Git |
| Projeto atual | Projeto | Arquivos, Prévia, Design, Memória, Histórico | Editor, O que a IA lê, Estilo do projeto, Ajustes do projeto, Equipe |
| Projeto atual | Entrega | Revisar, PRs, issues e CI, Publicar | Checagens, CI/CD, Segredos, Infra |
| Projeto atual | Qualidade | Testes, Segurança, Evals, Custo, Economia | Laboratório RAG, Carga, Uso do app |
| Projeto atual | Biblioteca | Skills, Agentes, MCPs, Bots, Modelos | Criar skill, Criar bot |
| Aplicativo | Ajustes | Geral, Personalizar, Perfis e contas, Privacidade, Aparelhos | Diagnóstico, Ferramentas de design, Relatar problema |

- **Lateral:** Nova tarefa, busca, destinos com nome e tarefas por estado. Ctrl+B recolhe. Recolhida, passar o mouse abre por cima da tela.
- **Topo:** voltar e avançar (Alt+← e Alt+→), troca de projeto, abas da área e avisos.
- **Troca de projeto:** também leva a Novo projeto, Abrir uma pasta, Bases prontas, Passo a passo, Ajustes e Equipe do projeto.
- **Botão Mais:** quando uma tela dele está aberta, o nome dela aparece no lugar de "Mais".
- **Rodapé:** uso das IAs abre Economia, gasto do dia abre Custo, e "esperam você" abre a lista do que precisa de resposta.
- **Ctrl+K:** encontra todas as telas. Nenhuma existe só ali.
- **Regra:** nunca mais de dois níveis. Tela nova entra em um "Mais" antes de virar aba.
- **A testar com gente de verdade:** aprovar uma tarefa pronta, e achar Design e Cópias, em até 5 segundos cada, sem ajuda.

## 5. Estados que toda tela precisa ter

Vazio, carregando, trabalhando, precisa de você, erro, pausado, teto de gasto atingido, sem internet e sem login.

## 6. O que não copiar agora

Celular, servidores remotos, robôs em Slack ou e-mail e dezenas de agentes compatíveis. São caros de manter e não são o nosso diferencial.

Editor, prévia do app, bots e equipe entraram no mapa, mas ficam fora do MVP.

## 7. Skills para planejar as telas

| Passo | Skill | Resultado |
|---|---|---|
| 1 | `wayfinder` | Mapa das decisões do produto |
| 2 | `grill-with-docs` | Regras e termos de cada tela |
| 3 | `prototype` | Protótipo descartável |
| 4 | `impeccable` (`shape` e `critique`) | Direção visual e crítica |
| 5 | `to-spec` | Especificação por tela |
| 6 | `to-tickets` | Tarefas com dependências |

## 8. Jornadas

Decisões da entrevista com o André. As jornadas 2 a 7 ainda vão ser fechadas.

### Jornada 1: criar ou abrir um projeto ✅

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

### Rodada 2: decisões gerais ✅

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

### Rodada 3: contas, modelos e quadro livre ✅

Fechada em 29/12/2026.

| Decisão | Motivo |
|---|---|
| Dois perfis podem rodar juntos, mas nunca duas contas no mesmo projeto | Não mistura empresa e pessoal |
| Limite do plano acabou: avisar, salvar e oferecer esperar ou usar a outra IA | O Guará nunca troca de conta sozinho |
| Claude e Codex rodam pelo programa instalado e pelo login da pessoa | Usa o plano, sem chave de API. A chave é opcional |
| Harness, QA, Git e CI começam de modelos, e a versão da pessoa fica no projeto | Pronto para iniciante, livre para quem sabe |
| O canvas tem dois modos: Fluxo, que se organiza sozinho, e Livre, com quadros ligados | O Livre traz o melhor do Maestri, com loop que tem limite de voltas e de gasto |

**Como fala com as IAs:** Claude Code por `claude -p`, em `stream-json`. Codex por `codex app-server`. Em 30/10/2026, a Anthropic informava que `claude -p` com login do plano gasta do limite do plano ([fonte](https://support.claude.com/en/articles/15036540-use-the-claude-agent-sdk-with-your-claude-plan)). Essa regra já mudou de rumo em 2026, então precisa ser conferida a cada versão.

### Rodada 4: tela mexível, ajudante e memória ✅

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

**Marca:** nome desenhado a partir da Satoshi Bold, em curvas, com acento em pixels. Arquivos em `docs/marca/`. O Guarazinho em pixels é provisório.

### Rodada 5: movimento, som e cor ✅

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

### Rodada 6: conselho com o Codex ✅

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

### Rodada 7: navegação ✅

Feita em 29/12/2026, em duas rodadas com o Codex. O menu tinha 13 ícones sem nome e misturava critérios.

| Ponto | Codex queria | Claude queria | Ficou |
|---|---|---|---|
| Destinos | 5 e Configurações | Separar Trabalho de Projeto | 7, em dois blocos |
| Abas em Trabalho | 7 | No máximo 5 | 5, e o resto em "Mais" |
| "Mais" de Trabalho | Dividir por assunto | Lista simples | Três títulos |
| Nomes | Sempre visíveis | Igual | Sempre visíveis |
| Caminho no topo | Projeto, área e tela | Sem caminho longo | Só projeto e abas |

A tabela completa está na seção 4.

### Rodada 8: tudo da tarefa em uma tela ✅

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

### Rodada 9: visual liso, como Orca e Octo ✅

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

### Rodada 10: app próprio, do zero, em Rust ✅

O André decidiu em 29/12/2026: o Guará é um app próprio, feito do zero em Rust, com mais recursos e mais personalização que o Orca. Não é plugin nem cópia do código dele. Por enquanto, só design e mapa.

Do Orca, depois da auditoria em [ORCA.md](ORCA.md):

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

### Rodada 11: MVP e o que fazer quando dá errado ✅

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

### Rodada 12: esteira dentro de Nova tarefa ✅

Feita em 29/12/2026, em entrevista com o André. Ainda não está desenhada.

| Tela | O que muda |
|---|---|
| T80 Nova tarefa | Mostra a esteira sugerida e o tamanho. Troca modelo e skills, liga ou desliga passos e salva em Minhas esteiras |
| T78 Agora | O terminal é o programa original. Ao lado do modelo fica o modo |
| T01 Primeiro uso | Ganha um passo: autorizar os hooks |
| T31 Ajustes | Ganha o modo padrão do projeto |

Continuam 14 telas no MVP. Os detalhes estão em [ESTEIRAS.md](ESTEIRAS.md).

### Notas por funcionalidade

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

## 9. Ferramentas de design

Checado em 29/12/2026, na documentação de cada uma.

| Ferramenta | Claude Code | Codex | Como entra |
|---|---|---|---|
| Skill `frontend-design` | Sim | A conferir | Biblioteca de skills |
| Figma | Lê e escreve | Lê e escreve | MCP oficial. Escrever pede plano pago |
| Paper | Lê e escreve | Lê e escreve | MCP do Paper Desktop, que precisa estar aberto |
| Claude Design | Comandos `/design` e `/design-sync` | Não encontrei | Só pelo Claude |

Fontes: [Figma](https://developers.figma.com/docs/figma-mcp-server/write-to-canvas), [Paper](https://paper.design/docs/mcp), [Claude Design](https://thenewstack.io/anthropic-claude-design-overhaul/).

## 10. Conferência: cada requisito tem tela?

Feita em 29/12/2026. Dos 59 requisitos, 58 têm tela. O RF-42 é técnico e não precisa.

| Requisito | Telas |
|---|---|
| RF-01 Criar projeto do zero ou da base RAG | T03 |
| RF-02 Abrir repositório existente e detectar a tecnologia | T33 |
| RF-03 Checar pré-requisitos e login dos agentes | T01 |
| RF-04 Entrevistar e gerar plano editável com critérios de aceite | T05 |
| RF-05 Dividir o plano em tarefas com dependências | T05, T09 |
| RF-48 Quadro de tarefas opcional, ligado aos agentes | T09 |
| RF-54 Modo guiado para iniciantes | T70 |
| RF-06 Outras cinco bases prontas | T28 |
| RF-07 Harness versionado, sem segredos e com migração | T33, T67, T34 |
| RF-08 Recomendar agentes e skills pela stack e pelo objetivo, com o motivo | T06 |
| RF-49 Memória própria do Guará, comum às IAs e à equipe pelo Git | T30 |
| RF-09 Conselheiro técnico: RAG, workflow ou agente? | T71 |
| RF-10 Harness para outros tipos de projeto | T67 |
| RF-56 Índice local do código, para a IA ler menos | T53 |
| RF-11 Claude Code e Codex no mesmo projeto | T80, T07, T66 |
| RF-12 Pausar, cancelar e retomar após queda | T78, T38, T07 |
| RF-13 Loops com limite de voltas, tempo e gasto | T78, T66, T07 |
| RF-50 Criar agentes próprios: papel, modelo e skills | T55 |
| RF-14 Modo híbrido: uma IA faz, outra revisa | T16, T67, T07 |
| RF-15 Agentes em paralelo, cada um no seu worktree | T78, T36 |
| RF-57 Modelo certo por tarefa, subindo de nível só se falhar | T08, T55 |
| RF-16 Agentes de segurança e otimização | T23, T26 |
| RF-17 Conselho entre as IAs conectadas: ideia, segurança, arquitetura | T13 |
| RF-18 Ver o fluxo ao vivo, com estado e custo | T07, T66 |
| RF-19 Configurar blocos: agente, modelo e skills | T08 |
| RF-20 Desenhar e ajustar o fluxo a partir de um grafo padrão | T07, T62 |
| RF-51 Salvar e reutilizar times e fluxos próprios | T56 |
| RF-21 Anotações e desenho livre | T66 |
| RF-22 Skills recomendadas, com origem, licença e versão travada | T25, T54 |
| RF-23 Skills próprias de front, back, otimização e segurança | T25 |
| RF-24 Catálogo de MCPs com permissão por ferramenta | T27 |
| RF-25 Assistentes para criar skills e MCPs | T29 |
| RF-26 Biblioteca pública | T25 |
| RF-27 30 casos de teste de exemplo, editáveis | T21 |
| RF-28 Medir busca e resposta separadamente | T21 |
| RF-29 Comparar chunking, busca e modelos | T22 |
| RF-30 Juiz calibrado com notas humanas | T21 |
| RF-31 Ataques simulados ao produto | T23 |
| RF-52 Testes de carga com limite de gasto | T24 |
| RF-32 Modo restrito até a pessoa confiar no repositório | T04 |
| RF-33 Permissões de leitura, escrita, comandos e rede | T04, T31, T55, T34 |
| RF-34 Segredos no cofre do sistema | T31 |
| RF-35 Mostrar quais dados saem da máquina | T60 |
| RF-36 Análise de código e dependências | T23 |
| RF-55 Conectar ao GitHub: criar repositório, commit e PR | T78, T79, T46, T63 |
| RF-37 Aprovar o diff antes de incorporar | T78, T15 |
| RF-38 Gerar CI com testes e evals | T47, T67 |
| RF-39 Painel de PRs, CI e falhas | T17 |
| RF-40 Mandar um agente corrigir o CI | T49 |
| RF-41 Deploy guiado e rollback com aprovação | T18 |
| RF-42 MCP próprio da IDE | Não precisa |
| RF-43 Uso por etapa: medido, estimado ou desconhecido | T78, T19 |
| RF-44 Teto estimado, com interrupção automática | T31, T08 |
| RF-45 Registro de passos, ferramentas e duração | T78, T20 |
| RF-53 Painel visual: custo do desenvolvimento e qualidade do produto | T19 |
| RF-58 Mostrar aproveitamento do cache e desperdício | T53 |
| RF-46 Tracing do produto criado | T72 |
| RF-59 Medir economia comparando com e sem cada recurso | T53 |
| RF-47 Erro em produção vira tarefa | T72 |
