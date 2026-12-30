# 0006: autoria só de pessoas

**Situação:** aceita
**Data:** 29/12/2026

## Problema

Claude Code e Codex podem colocar a própria assinatura em commits e PRs. Com isso, a IA aparece como contribuidora do projeto.

## Decisão

Usar IA é livre. Aparecer como autora, coautora ou no rodapé, não. Quem envia responde pelo código.

## Consequências

- `.claude/settings.json` e `.codex/config.toml` desligam a assinatura.
- O gancho `commit-msg` barra no commit, e o fluxo `autoria.yml` confere o PR.
- Citar uma IA no texto continua permitido, como em "feat: ler tokens do Claude".
