# Como trabalhar no Guará

## Primeira vez

1. Instale o [Rust](https://rustup.rs), o Git e o [GitHub CLI](https://cli.github.com).
2. Clone o repositório e ligue a conferência de autoria:

   ```
   gh repo clone andredeomondes/guara
   cd guara
   git config core.hooksPath .githooks
   ```

3. Confira se o Git usa o seu nome e o e-mail da sua conta do GitHub: `git config user.name` e `git config user.email`.
4. Leia o [contexto](docs/CONTEXTO.md). O resto, só quando precisar: [índice dos documentos](docs/README.md).

5. Instale as skills do [Matt Pocock](https://github.com/mattpocock/skills), que usamos para decidir, dividir e revisar:

   ```
   claude plugin install mattpocock-skills@claude-plugins-official
   codex plugin marketplace add mattpocock/skills
   codex plugin add mattpocock-skills@mattpocock
   ```

   Não precisa rodar o `setup-matt-pocock-skills`: o repositório já está configurado, em `docs/agents/`.

| Para | Skill |
|---|---|
| Pensar uma ideia antes de decidir | `grill-with-docs` |
| Escrever e dividir | `to-spec`, `to-tickets` |
| Programar | `implement`, `tdd` |
| Achar um bug difícil | `diagnosing-bugs` |
| Revisar | `code-review` |

## Do pedido à main

1. **Pegue uma issue** e coloque o seu nome nela. Sem issue, crie uma.
2. **Crie uma branch** a partir da `main`.
3. **Abra o PR** cedo, como rascunho se ainda não terminou.
4. **Outra pessoa revisa.** Quem escreveu não aprova o próprio PR.
5. **Junte com squash.** Um PR vira um commit na `main`. Depois, apague a branch.

Ninguém envia direto para a `main`. No repositório privado gratuito o GitHub não bloqueia isso, então vale a combinação.

## Nomes

| O quê | Formato | Exemplo |
|---|---|---|
| Branch | `tipo/assunto-curto` | `feat/ler-tokens-do-claude` |
| Commit e título do PR | `tipo: o que muda` | `feat: ler tokens do Claude` |

Tipos: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`.

Documentos, issues e PRs em português. Nomes no código em inglês. Os termos do projeto estão no [glossário](GLOSSARY.md).

## Tamanho

Um PR faz uma coisa só. Perto de 300 linhas é o ideal. Passou muito disso, divida.

## Quem decide

O André Deomondes ([@andredeomondes](https://github.com/andredeomondes)) lidera o projeto.

| Assunto | Quem decide |
|---|---|
| Como fazer uma tarefa | Quem pegou a tarefa |
| Se o PR está bom | Quem revisa |
| Produto, prioridade, arquitetura e o que entra na versão | A equipe conversa, e o André dá a palavra final |

A regra de revisão vale para todos, inclusive para o André. Quem discordar de uma decisão escreve o motivo na ADR, e ela fica registrada mesmo se não for aceita.

## Decisões

| O que mudou | Onde registrar |
|---|---|
| Arquitetura, tecnologia ou algo caro de desfazer | Uma ADR nova em [`docs/adr/`](docs/adr/README.md) |
| Produto, prioridade ou regra fácil de mudar | Uma linha em [decisoes.md](docs/produto/decisoes.md) |
| Um nome | O [glossário](GLOSSARY.md) |

No mesmo PR da mudança. Assim a conversa acontece na revisão e fica registrada.

## Autoria

Pode usar IA à vontade para trabalhar. Quem envia responde pelo código.

**A autoria é só de pessoas.** Nenhuma IA aparece como autora, coautora ou no rodapé de commits, PRs e issues. O repositório já desliga isso no Claude Code e no Codex, o gancho do passo 2 barra no commit e o GitHub confere em cada PR.

## Conferir antes do PR

Quando já existir código Rust:

```
cargo fmt --check
cargo clippy --all-targets -- -D warnings
cargo test
```

## Licença

O que você envia entra sob a [Apache 2.0](LICENSE).
