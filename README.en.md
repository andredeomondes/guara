<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/marca/guara-completo-escuro.svg">
  <img src="docs/marca/guara-completo-claro.svg" alt="Guará" width="320">
</picture>

**Several AIs in the same project, without losing control.**

A local app that coordinates Claude Code and Codex: one builds, the other reviews, tests prove it, and you approve.

[Português](README.md)

</div>

![Two tasks side by side: the code Claude changed and a question from Codex](docs/imagens/agora.png)

> [!NOTE]
> **You can't install it yet.** Guará is in the planning stage: screens, architecture and decisions exist, code doesn't. Images come from the interactive design, with sample data. The docs are in Portuguese for now.

## Why

People who code with several agents lose track of what each one is doing. One AI forgets what the other decided. And agents say "done" while a test is failing.

## How

- **The original terminal.** The real Claude Code and Codex, each in its own copy of your project. You can watch and type.
- **"Done" needs proof.** Guará runs the tests, not the agent.
- **The writer never reviews.** One AI builds, the other checks.
- **Shared memory.** Decisions are Markdown files in Git, read by every AI and by your team.
- **You stay in charge.** Nothing reaches GitHub or `main` without your yes.
- **Local.** No server of ours, no Guará account, no telemetry.

A small text change shouldn't go through the same process as a login system. You write the request, Guará suggests a **pipeline**, and you can change models, skills and steps, then save it as your own.

![New task window with the medium pipeline open for editing](docs/imagens/nova-tarefa.png)

## Status

- [x] Idea, requirements and decisions
- [x] 84 screens designed, 14 in the MVP
- [x] Architecture on paper
- [x] Proof of agent supervision on Windows
- [ ] Terminal that renders correctly
- [ ] The same proof on macOS and Linux
- [ ] Engine, from the command line
- [ ] App

Built with Rust, Tauri 2, Svelte 5 and SQLite.

## License

Created and led by [André Deomondes](https://github.com/andredeomondes). [Apache 2.0](LICENSE), which doesn't cover the name or the brand. Guará is independent and not affiliated with Anthropic, OpenAI or Orca.
