# Design

Como o Guará parece e se comporta. As telas prontas estão no canvas "Design do Guará", mantido pelo André. Como cada regra nasceu está no [histórico](../historico/2026-12-29-rodadas-de-design.md).

## Aparência

- **Do Maestri:** canvas com grade leve e linhas entre passos.
- **Do Octo:** lista de agentes por estado, com "Precisa de você" no alto.
- **Do Orca:** menu, abas e painel direito colados. Terminal, arquivo e prévia na mesma fileira de abas. Uso no rodapé.
- **Liso e compacto:** painéis separados por linha fina, letra de 13 a 14 px, cantos de 7 a 10 px. O vidro ficou só no Guarazinho.
- **Cor:** laranja do guará, `#FF8547`, como único destaque. Vermelho só para erro.
- **Personalização:** cor, tamanho, menu, painéis e layouts. A aba Aprovar não pode ser escondida.
- **Tema claro:** depois do MVP. As cores ficam em um lugar só no código.
- **Uma ação principal por tela**, em botão branco. "Nova tarefa" é a única em laranja.
- **Letra de máquina** só em código, terminal e branch.

## Navegação

São 7 destinos, com no máximo 5 abas cada. O menu mostra só Início, Trabalho, Projeto e Ajustes. O resto fica em um "Mais", sempre visível.

| Grupo | Destino | Abas | Mais |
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

## Movimento e som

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
- **Rolagem:** a barra do Windows nunca aparece. Nos painéis, uma linha fina e escura surge com o mouse em cima.
- **Menu lateral:** vem aberto, com 244 px. `Ctrl B` ou um clique na borda recolhe para 44 px. Recolhido, passar o mouse abre por cima.
- **Guarazinho:** mora no canto inferior direito, em cima da barra de uso, sem cobrir a tela.

## O que protege a pessoa não muda de lugar

Aprovação, avisos e barra de uso ficam sempre no mesmo canto. Quase todo o resto a pessoa pode mover.

## Marca

Lobo-guará formando o G, desenho do André. O nome foi desenhado a partir da Satoshi Bold, com acento em pixels. Arquivos em [marca/](../marca/). O Guarazinho em pixels é provisório.
