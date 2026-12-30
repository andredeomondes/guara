# Contas e perfis

O motivo está na [ADR 0011](../adr/0011-uma-pasta-de-login-por-perfil.md). Conferido na documentação oficial em 29/12/2026.

## Como fica para a pessoa

| Perfil | Claude | Codex | Git |
|---|---|---|---|
| Pessoal | Conta pessoal | Conta pessoal | E-mail pessoal |
| Empresa | Conta da empresa | Nenhuma | E-mail da empresa |
| Cliente X | Outra conta | Outra conta | E-mail do cliente |

- Dá para ter quantos perfis quiser.
- Cada projeto pertence a um perfil. A troca é do projeto inteiro e pede confirmação.
- Dois perfis podem trabalhar ao mesmo tempo, em projetos diferentes.
- O nome e a cor do perfil ficam sempre à vista, para ninguém se enganar.
- Quem já usa o Claude Code não faz login de novo: a pasta atual vira o primeiro perfil.

## O que cada perfil separa

| Separado | Dividido |
|---|---|
| Login, conversas e uso do plano | O app e a aparência |
| Gastos e tetos | As esteiras que a pessoa marcar para todos |
| Memória curta e busca | |
| Nome e e-mail do Git, e a conta do GitHub 💡 | |

## Como funciona

1. O motor abre o programa com a pasta do perfil: `CLAUDE_CONFIG_DIR` no Claude Code e `CODEX_HOME` no Codex.
2. O login acontece no próprio programa. O Guará não vê, não copia e não guarda a senha.
3. Antes de abrir, o motor tira do ambiente chaves soltas, como `ANTHROPIC_API_KEY`.
4. Antes do primeiro commit, confere se o e-mail do Git é o do perfil.

## Cuidados

- **Chave solta no computador vence o login.** Uma `ANTHROPIC_API_KEY` esquecida pode cobrar na conta errada. Por isso o passo 3.
- **Hooks são por pasta.** Um perfil novo precisa instalar e autorizar os hooks, ou fica sem supervisão. Sem hooks, o Guará não começa a tarefa.
- **Conta do Claude Console sem chave** não se separa por pasta. O Guará avisa e pede para usar só uma.
- **Mac:** o Claude guarda o login no Keychain, separado por pasta. Sites antigos dizem que não funciona, mas a documentação atual diz que sim. Falta testar.
- **Conta da empresa segue a regra da empresa.** Ela pode proibir programas de fora.
- **Perfil não serve para fugir do limite do plano.** O Guará nunca troca de conta sozinho.

## Em que fase

| Parte | Fase |
|---|---|
| O motor já recebe o perfil, com um só | MVP |
| Criar vários perfis e ligar cada projeto (T63) | Em seguida |

Fontes: [várias contas no Claude Code](https://code.claude.com/docs/en/authentication.md#log-in-with-multiple-accounts), [login no Codex](https://developers.openai.com/codex/auth).
