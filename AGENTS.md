# Guará

IDE de engenharia de IA em Rust, criada por André Deomondes. Em fase inicial.

Fale com a pessoa em português do Brasil. Nomes no código em inglês.

## Onde procurar

Abra só o que a tarefa pedir.

- `docs/CONTEXTO.md`: o que é o projeto e onde estamos. Leia primeiro
- `docs/produto/mvp.md`: o que o MVP faz e como testar
- `docs/produto/requisitos.md`: requisitos (RF e RNF) e a tela de cada um
- `docs/produto/telas.md` e `design.md`: telas (T), navegação e visual
- `docs/produto/decisoes.md`: decisões de produto e o que está em aberto
- `docs/arquitetura/`: partes do código, esteiras, memória, contas e segurança
- `docs/adr/`: decisões caras e motivos. Valem mais que os outros documentos
- `.guara/`: time, esteiras e limites deste repositório. Rascunho do formato
- `GLOSSARY.md`: nome certo de cada coisa

`docs/historico/` e `docs/pesquisa/` não são regra. Não siga o que está ali sem conferir nos outros.

Se o código ou uma tarefa contrariar esses documentos, pare e pergunte.

## Tamanho das tarefas

- Uma tarefa entrega uma coisa só, que dá para ver funcionando.
- Antes de codar, diga qual comando prova que deu certo e o resultado esperado.
- Deve caber em 30 minutos e em cerca de 300 linhas de diff. Se passar, pare e proponha dividir.
- Faça só o que a tarefa pede. Ideia extra vira issue.

## Regras

- Trabalhe em uma branch por tarefa. Nunca envie direto para `main`.
- Quem escreve não revisa. Merge só com aprovação da pessoa.
- Depois de 3 tentativas com o mesmo erro, pare e explique.
- `guara-core` não chama IA, Git nem interface.
- Crie uma parte nova em `crates/` só na tarefa que precisar dela.
- Nunca grave senha, token ou chave no código, nos registros ou nos documentos.
- Dependência nova precisa de motivo no PR.
- Cada informação mora em um documento só. Mudou algo decidido, atualize o documento no mesmo PR.
- Mudança de arquitetura ou de tecnologia pede uma ADR no mesmo PR.
- A autoria é só de pessoas. Nenhuma IA aparece como autora, coautora ou no rodapé de commits, PRs e issues.

## Conferir antes de entregar

Quando já existir código Rust:

```
cargo fmt --check
cargo clippy --all-targets -- -D warnings
cargo test
```

## Agent skills

### Issue tracker

Issues no GitHub (`andredeomondes/guara`), via CLI `gh`. Ver `docs/agents/issue-tracker.md`.

### Triage labels

Etiquetas padrão: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. Ver `docs/agents/triage-labels.md`.

### Domain docs

Single-context: um `GLOSSARY.md` + `docs/adr/`. Ver `docs/agents/domain.md`.
