# Guará

IDE de engenharia de IA, feita em Rust. Várias IAs trabalham juntas no seu projeto, sem perder o contexto, e você vê quanto custa e se está ficando bom.

**Criado e liderado por André Deomondes** ([@andredeomondes](https://github.com/andredeomondes))

> Em planejamento: as telas e os documentos existem, o código ainda não. Repositório privado por enquanto, com plano de virar open source.

## O que vai fazer

- Usar Claude Code e Codex no mesmo projeto, em paralelo ou um revisando o outro.
- Desenhar o fluxo de trabalho em um canvas, com limites de voltas, tempo e gasto. Vem depois do MVP.
- Guardar decisões e contratos em uma memória que a equipe compartilha pelo Git.
- Recomendar agentes, modelos e skills, com o motivo.
- Mostrar custo por etapa e a qualidade do que foi criado.

Tudo roda no seu computador.

O [MVP](docs/PROJETO.md#21-ordem-de-construção-) tem 14 telas e painéis: pedir uma tarefa, uma IA faz, a outra revisa, você aprova e o PR sai no seu nome.

## Como trabalhar aqui

Comece pelo [CONTRIBUTING.md](CONTRIBUTING.md): instalação, branches, revisão e a regra de autoria. A próxima tarefa é a [issue 2](https://github.com/andredeomondes/guara/issues/2), a estrutura em Rust.

## Pastas

| Pasta | O que tem |
|---|---|
| `docs/` | Projeto, arquitetura, telas, decisões e marca |
| `crates/` | Código em Rust. Nasce na issue 2 |
| `scripts/` e `.githooks/` | Conferência de autoria |
| `.github/` | Modelos de issue e PR, e checagens |

## Documentos

- [Projeto](docs/PROJETO.md): visão, requisitos e decisões
- [Arquitetura](docs/ARQUITETURA.md): como as partes se encaixam
- [Telas](docs/TELAS.md): mapa das telas
- [Decisões](docs/adr/README.md): o que escolhemos e por quê
- [Glossário](GLOSSARY.md): os nomes que usamos
- [Todos os documentos](docs/README.md)

## Licença

[Apache 2.0](LICENSE)
