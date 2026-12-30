<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/marca/guara-completo-escuro.svg">
  <img src="docs/marca/guara-completo-claro.svg" alt="Guará" width="320">
</picture>

**Várias IAs no mesmo projeto, sem perder o controle.**

App local que coordena o Claude Code e o Codex: um faz, o outro revisa, os testes provam e você aprova.

[Contexto em 5 minutos](docs/CONTEXTO.md) · [Telas](docs/produto/telas.md) · [MVP](docs/produto/mvp.md) · [Contribuir](CONTRIBUTING.md) · [English](README.en.md)

![Situação: em planejamento](https://img.shields.io/badge/situação-em_planejamento-FF8547) ![Licença Apache 2.0](https://img.shields.io/badge/licença-Apache_2.0-555) ![Rust e Tauri](https://img.shields.io/badge/Rust_+_Tauri-555)

</div>

![Duas tarefas lado a lado: o código que o Claude mudou e uma pergunta do Codex](docs/imagens/agora.png)

> [!NOTE]
> **Ainda não dá para instalar.** O projeto está em planejamento: existem as telas, a arquitetura e as decisões. As imagens são do desenho interativo, com dados de exemplo.

## O problema

Quem programa com vários agentes perde a conta do que cada um faz. Uma IA esquece o que a outra decidiu. E o agente diz "pronto" com o teste quebrado.

## Como o Guará resolve

| | |
|---|---|
| **Terminal original** | O Claude Code e o Codex de verdade, cada um em uma cópia do projeto. Você vê e digita |
| **"Pronto" precisa de prova** | Quem roda o teste é o Guará, não o agente |
| **Quem escreve não revisa** | Uma IA faz e a outra confere |
| **Memória da equipe** | As decisões ficam em Markdown, no Git. Todas as IAs leem as mesmas |
| **Você no controle** | Nada vai para o GitHub ou para a `main` sem o seu sim |
| **Local** | Sem servidor nosso, sem conta no Guará e sem telemetria |

## Cada tarefa no caminho certo

Mudar um texto não precisa do mesmo processo de um login. Você escreve o pedido, o Guará sugere uma **esteira**, e dá para trocar modelo, skills e passos, e salvar a sua.

![Janela Nova tarefa, com a esteira média aberta para personalizar](docs/imagens/nova-tarefa.png)

## Quando dá errado, ele para e pergunta

Depois de três tentativas, o agente não fica gastando à toa. Você dá uma dica, passa para a outra IA ou tenta de novo.

![O teste falhou três vezes e o Guará oferece três saídas](docs/imagens/teste-falhou.png)

## Trabalho e pessoal separados

Cada perfil tem as próprias contas, memória e gastos, e cada projeto pertence a um. O login acontece no próprio programa: o Guará não vê a sua senha.

![Três perfis: Pessoal, Empresa e Cliente X](docs/imagens/perfis.png)

## Onde estamos

- [x] Ideia, requisitos e decisões
- [x] 84 telas desenhadas, 14 no MVP
- [x] Arquitetura no papel
- [x] Prova da supervisão dos agentes no Windows
- [ ] Terminal com a tela desenhada certo
- [ ] A mesma prova em Mac e Linux
- [ ] Motor, por linha de comando
- [ ] App

O que vem depois está no [roteiro](docs/produto/roteiro.md).

## Tecnologia

Rust, Tauri 2, Svelte 5 e SQLite. Os motivos estão nas [decisões de arquitetura](docs/adr/README.md).

## Pastas

| Pasta | O que tem |
|---|---|
| `docs/` | Contexto, produto, arquitetura, decisões e pesquisa. O [índice](docs/README.md) diz onde está cada coisa |
| `.guara/` | O time de agentes e as esteiras deste repositório. É o primeiro exemplo do formato |
| `GLOSSARY.md` | Os nomes que usamos |

O código em Rust vai morar em `crates/`, que ainda não existe.

## Participar

Leia o [CONTRIBUTING.md](CONTRIBUTING.md). Pode usar IA à vontade, mas a autoria é só de pessoas. Achou uma falha de segurança? Veja o [SECURITY.md](SECURITY.md).

## Licença e créditos

Criado e liderado por [André Deomondes](https://github.com/andredeomondes). Código e documentos sob a [Apache 2.0](LICENSE), que não cobre o nome nem a marca.

O jeito de organizar as telas teve como referência o [Orca](https://github.com/stablyai/orca), o Octo e o Maestri. O Guará é um projeto independente, sem ligação com eles, com a Anthropic ou com a OpenAI.
