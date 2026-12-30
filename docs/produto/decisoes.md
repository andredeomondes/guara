# Decisões de produto

Uma linha cada. Decisão técnica, cara de mudar, vira uma [ADR](../adr/README.md). Aqui ficam as de produto.

Mudou de ideia? Troque a linha e conte o motivo no PR. O Git guarda a antiga.

## Produto

- **Público:** dev que já programa e também iniciante. 💡 Validar primeiro com devs.
- **MVP:** 14 telas e painéis e 19 requisitos.
- **Editor visual de esteiras:** logo depois do MVP.
- **Infra e automação:** depois do MVP. Infra começa só lendo.
- **Personalização:** agentes, modelos, skills e esteiras podem ser trocados.
- **Quadro de tarefas:** opcional.
- **Nome:** Guará. Identificador técnico: `guara-ide`, livre no crates.io, npm e PyPI em 24/12/2026. O nome `guara` já está ocupado no npm e no PyPI.
- **Base RAG:** do zero, com Next.js, Postgres e pgvector.
- **Primeiro deploy:** Vercel com Neon. Railway em seguida.
- **Licença:** Apache 2.0.
- **Autoria:** criado por André Deomondes. Só pessoas aparecem como autoras.
- **Aparência:** lisa e compacta, com Orca, Octo e Maestri como referência.

## Como os agentes trabalham

- **Esteiras:** vêm modelos prontos por tamanho de tarefa, e a pessoa duplica, ajusta e salva as suas. Ver [esteiras.md](../arquitetura/esteiras.md).
- **Terminal:** o programa original em cada tarefa, supervisionado por hooks.
- **Modos:** Perguntar tudo, Livre na cópia (padrão) e Livre total, com quatro travas em todos.
- **Uma IA ou duas:** funciona com uma e recomenda as duas.
- **Outras IAs:** depois do MVP, pelo OpenCode.
- **Skills de base:** as do Matt Pocock, no máximo 3 por agente.
- **Várias IAs:** trabalham no mesmo projeto sem perder o contexto.
- **Skills:** recomendadas pela linguagem, stack e objetivo.
- **Agentes em paralelo:** já no MVP. 3 por padrão, ajustável.
- **Fechar a janela:** o Guará vai para perto do relógio e os agentes continuam em um motor separado.
- **Memória:** própria e embutida. Curta no computador, longa no Git, compartilhada com a equipe.
- **Conflito entre agentes:** um agente resolve, os testes rodam e a pessoa aprova.
- **Mudança de plano:** detalhe é do agente, dúvida é do planejador, o que é grande é da pessoa.
- **Economia de tokens:** faz parte do produto e é medida pelo custo por tarefa aprovada.

## Projeto e código

- **Sistemas:** Windows, Mac e Linux desde o MVP.
- **Origem:** do zero e em Rust. Privado por enquanto, open source depois.
- **Stack:** Rust e Tauri 2, detalhada em [arquitetura](../arquitetura/visao-geral.md).
- **Git e testes:** no MVP. **CI:** logo em seguida. Deploy guiado na segunda fase.
- **GitHub:** repositório privado em `andredeomondes/guara`. A organização `guara-ide` está reservada.
- **Atualização:** automática, a partir das versões publicadas no GitHub.
- **Limite do plano:** avisar, salvar e oferecer esperar ou usar a outra IA. Nunca trocar de conta sozinho.
- **Perfis:** quantos a pessoa quiser, como Pessoal e Empresa, com contas, memória e gastos próprios. Cada projeto pertence a um. Ver [contas.md](../arquitetura/contas.md).

## Em aberto ❓

| Pergunta | Sugestão |
|---|---|
| Quais embeddings na base RAG? | OpenAI por padrão, trocável |
| Em quais idiomas sai o app? | Português e inglês desde o início |
| Vai ter telemetria? | Nenhuma por padrão |
| Tema claro? | Depois do MVP. Ainda sem desenho |
| Pasta sem Git, mudança não salva e login que falha ao abrir? | Oferecer `git init`, avisar e não tocar, e mostrar o passo que falta |
| Nomes dentro de `.guara/` em português ou inglês? | Inglês antes de abrir ao público, porque vira um formato que outros vão usar |
| De quem é o nome e a marca? | A combinar entre a equipe |
| Nome no INPI e domínios? | Consultar antes de abrir ao público |
