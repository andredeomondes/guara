# Guará

IDE de engenharia de IA, feita em Rust. Várias IAs trabalham juntas no seu projeto, sem perder o contexto, e você vê quanto custa e se está ficando bom.

**Criado e liderado por André Deomondes** ([@andredeomondes](https://github.com/andredeomondes))

> Em planejamento: as telas e os documentos existem, o código ainda não. Repositório privado por enquanto, com plano de virar open source.

## O que vai fazer

- Abrir o Claude Code e o Codex originais, cada um em uma cópia do seu projeto.
- Levar cada tarefa por uma esteira: fazer, testar, outra IA revisar, você aprovar.
- Guardar decisões em uma memória que as IAs e a equipe dividem pelo Git.
- Trazer esteiras prontas para quem começa, e deixar tudo editável para quem já sabe.
- Mostrar o custo e se o resultado está bom.

Tudo roda no seu computador. **Comece pelo [contexto](docs/CONTEXTO.md)**, em cinco minutos.

## Como trabalhar aqui

Comece pelo [CONTRIBUTING.md](CONTRIBUTING.md): instalação, branches, revisão e a regra de autoria.

## Pastas

| Pasta | O que tem |
|---|---|
| `docs/` | [Contexto](docs/CONTEXTO.md), produto, arquitetura, decisões e pesquisa. O [índice](docs/README.md) diz onde está cada coisa |
| `.guara/` | O time de agentes, as esteiras e os limites deste repositório. É o primeiro exemplo do formato |
| `crates/` | Código em Rust. Ainda não existe |
| `scripts/` e `.githooks/` | Conferência de autoria |
| `GLOSSARY.md` | Os nomes que usamos |

## Licença

[Apache 2.0](LICENSE)
