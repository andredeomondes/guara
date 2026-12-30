#!/bin/sh
# Barra assinatura de IA em commits e PRs. Falar de uma IA no texto é permitido.
#   scripts/autoria.sh mensagem ARQUIVO     confere um texto
#   scripts/autoria.sh commits BASE FIM     confere os commits entre BASE e FIM
set -eu

NOMES='claude|anthropic|codex|openai|chatgpt|copilot|cursor|gemini|devin|grok|windsurf'
# Palavra inteira, para não barrar nomes de gente, como Claudete.
IA="(^|[^[:alnum:]])($NOMES)([^[:alnum:]]|\$)"
LINHA="^[[:space:]]*(co-authored-by|signed-off-by|assisted-by|generated-by)[[:space:]]*:(.*[^[:alnum:]])?($NOMES)([^[:alnum:]]|\$)"
RODAPE="(generated|created|written|made|gerado|feito) (with|by|com|por) \[?($NOMES)([^[:alnum:]]|\$)|^[[:space:]]*(claude|codex)-session[[:space:]]*:"

confere_texto() {
  if grep -inE "$LINHA|$RODAPE" "$1"; then
    echo "Assinatura de IA encontrada. A autoria é só de pessoas: apague a linha acima." >&2
    return 1
  fi
}

case "${1:-}" in
  mensagem)
    confere_texto "$2"
    ;;
  commits)
    erro=0
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    lista=$(git rev-list "$2..$3")
    for c in $lista; do
      git log -1 --format=%B "$c" > "$tmp"
      confere_texto "$tmp" || { echo "  no commit $c" >&2; erro=1; }
      if git log -1 --format='%an <%ae>%n%cn <%ce>' "$c" | grep -iE "$IA"; then
        echo "Uma IA aparece como autora do commit $c." >&2
        erro=1
      fi
    done
    exit "$erro"
    ;;
  *)
    echo "Uso: autoria.sh mensagem ARQUIVO | commits BASE FIM" >&2
    exit 2
    ;;
esac
