# Segurança

**Legenda:** ✅ decidido · 💡 sugestão, ainda não aprovada · ❓ em aberto

## Regras do Guará

- Repositório novo abre em modo restrito: nenhum script, MCP ou skill dele roda antes da aprovação.
- O agente pode editar e testar no próprio worktree.
- Merge, deploy, acesso a segredos, sair da cópia e gasto acima do teto pedem aprovação em qualquer modo ([ADR 0010](../adr/0010-travas-que-nenhum-modo-remove.md)).
- Só a janela e a linha de comando da própria pessoa falam com o motor.
- Hook de antes da ação que falha barra a ação. Tarefa que anda sem mandar avisos para.
- A pergunta "você confia nesta pasta?" de cada agente é respondida pela pessoa, nunca pelo Guará.
- O Guará não guarda senha dos programas. Os segredos dele, quando existirem, ficam no cofre do sistema. Todos são mascarados nos registros.
- Worktree separa arquivos, mas não é uma barreira de segurança. O limite real vem das permissões e do sandbox de cada agente.

## O que o Guará confere

**Do código criado** ✅
- Análise de código, dependências e segredos.
- Autenticação e autorização.
- Em produtos de IA: injeção de prompt, vazamento de dados e ferramentas com permissão demais.

**Da própria IDE** 💡
- Agentes limitados à cópia da tarefa e a comandos permitidos.
- Segredos no cofre do sistema, nunca no prompt nem no harness.
- Skills e MCPs de terceiros com origem visível, versão travada e revisão antes de instalar.
- Texto vindo de sites, issues e logs é tratado como dado, não como ordem.
- Registro de tudo que cada agente fez.

**Referências de segurança** 💡

- **Trail of Bits:** skills de revisão, sem depender de um fornecedor de IA.
- **Codex Security (OpenAI):** é uma ferramenta de linha de comando, não uma skill. Varre o projeto ou só as mudanças, valida achados e sugere correções. Entra como opção para quem tem conta OpenAI, e o resultado (SARIF) aparece na tela de Segurança.
- **OWASP Top 10 para LLM:** lista de base para produtos com IA.
