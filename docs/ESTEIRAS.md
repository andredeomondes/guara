# Esteiras

Como uma tarefa anda no Guará. O motivo está na [ADR 0009](adr/0009-esteira-em-passos-iguais.md). Os nomes seguem o [glossário](../GLOSSARY.md).

## O que todo passo responde

| Parte | Pergunta | Exemplo |
|---|---|---|
| Quem faz | Qual agente, modelo, skills e MCPs? | Codex, modelo forte, `code-review` |
| O que recebe | Qual o mínimo para trabalhar? | O plano e a lista de arquivos mudados |
| Pronto quando | Qual a prova? | Todos os testes passam |
| Se falhar | O que acontece? | Tenta de novo, usa um modelo mais forte ou chama a pessoa |
| Limite | Até onde vai? | 3 tentativas, 20 minutos, US$ 3,00 |

"O agente disse que terminou" não é prova.

## O tamanho escolhe o caminho

| Tamanho | Exemplo | Caminho | Fase |
|---|---|---|---|
| Pequena | Mudar um texto | Fazer, testar | MVP |
| Média | Filtro por data | Plano curto, fazer, testar, outra IA revisa | MVP |
| Grande | Login com pagamento | Entrevista, plano, dividir. Cada parte segue o caminho médio | MVP |

O Guará sugere o tamanho com o motivo, e a pessoa troca com um clique.

## Projeto do zero (em seguida)

O objetivo é decidir pouco, decidir certo e ter algo funcionando logo.

| Passo | O que acontece | Pronto quando | A pessoa aprova |
|---|---|---|---|
| 1. Entender | Entrevista curta: quem usa, qual problema, o que fica de fora | Cabe em uma página | Sim |
| 2. Nomear | Lista as partes do sistema | A pessoa reconhece os nomes | |
| 3. Decidir | Só o que é caro de mudar depois | Cada decisão tem o motivo em 3 linhas | Sim |
| 4. Desafiar | Outra IA tenta cortar, não acrescentar | O que sobrou é necessário | |
| 5. Esqueleto | Uma função mínima, da tela ao banco, com teste | Abre e funciona | |
| 6. Fatiar | O resto vira tarefas pequenas | A ordem faz sentido | Sim |

### Regras contra o exagero

O revisor do passo 4 confere uma por uma:

1. Um programa e um banco. Separar exige um motivo de hoje, não "se crescer".
2. Cada peça responde qual requisito quebra sem ela. Se nenhum, sai.
3. Tecnologia comum, que a equipe já conhece, vem antes da novidade.
4. O que é fácil de mudar depois não se discute agora.
5. O que foi cortado vai para a lista "quando precisar", com o sinal que faz voltar.

Nunca se corta: login seguro, backup, proteção de senhas e teste do caminho principal.

## Modelo e skills por passo

| Passo | Modelo | Skills |
|---|---|---|
| Entrevistar e planejar | Forte | `grill-with-docs`, `to-spec`, `to-tickets` |
| Programar | Médio | `implement`, `tdd` |
| Procurar no código | Barato | Nenhuma |
| Achar bug difícil | Forte | `diagnosing-bugs` |
| Revisar | Forte, da outra IA | `code-review` |

As skills são do [Matt Pocock](https://github.com/mattpocock/skills), licença MIT. Cada linguagem e framework acrescenta as suas. No máximo 4 por agente: skill demais gasta contexto e confunde. Quem tem uma IA só recebe a revisão dela mesma, em conversa nova, marcada como mais fraca.

## Personalizar

| Quem | O que faz | Fase |
|---|---|---|
| Vibe coder | Escreve o pedido, e o Guará escolhe | MVP |
| Programador | Troca modelo e skills, liga ou desliga passos e salva em Minhas esteiras | MVP |
| Engenheiro de IA | Edita o arquivo em `.guara/` e compartilha pelo Git | MVP |
| Todos | Arrastar passos em um editor visual | Em seguida |
| Todos | Importar de outra pessoa, vendo antes o que pode fazer | Em seguida |

- Uma esteira salva vale para um projeto ou para todos.
- Modelo pronto não muda: personalizar é duplicar.
- Toda mudança guarda a versão anterior.
- Nenhuma esteira remove as [quatro travas](adr/0010-travas-que-nenhum-modo-remove.md).

## Medir e aprender

- **Desde o MVP, só gravar:** aprovada de primeira ou não, tentativas, tempo e custo de cada tarefa, por versão da esteira.
- **Em seguida, mostrar:** custo por tarefa aprovada e taxa de aprovação de primeira.
- **Depois, aprender:** quando a pessoa corrige a mesma coisa duas vezes, o Guará propõe uma regra. Ela aceita ou não.

## Ordem do que vem depois do MVP

1. Projeto do zero.
2. Editor visual e importação.
3. Outras IAs, pelo [OpenCode](https://opencode.ai).
4. Conselho: cada IA responde sozinha, critica as outras e uma junta tudo. Só para arquitetura, porque custa várias vezes mais.
5. Automação por horário e por [MCP Events](https://modelcontextprotocol.io/extensions/events/overview.md). O texto de um evento é dado, nunca ordem.
6. Infra, começando pela Hostinger e só lendo: ver, avisar e sugerir. Mudar exige o sim da pessoa. Apagar exige backup antes.
