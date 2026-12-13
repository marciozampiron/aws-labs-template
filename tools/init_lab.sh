#!/usr/bin/env bash
# Transforma um repo criado a partir do aws-labs-template em um lab.
# Uso (na raiz do repo novo, ex.: aws-lab-02-bedrock-knowledge-base):
#   ./tools/init_lab.sh <NN> <slug> "<título>"
#   ex.: ./tools/init_lab.sh 02 bedrock-knowledge-base "Knowledge Base gerenciada com S3 Vectors"
set -euo pipefail
cd "$(dirname "$0")/.."
[ $# -eq 3 ] || { echo "Uso: $0 <NN> <slug> \"<título>\""; exit 1; }
[ -f LAB_README.md ] || { echo "Este repo já foi inicializado (não há LAB_README.md)"; exit 1; }
NN="$1"; SLUG="$2"; TITLE="$3"
[[ "$NN" =~ ^[0-9]{2}$ ]] || { echo "NN precisa ter 2 dígitos (ex.: 02)"; exit 1; }
[[ "$SLUG" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || { echo "slug em kebab-case, minúsculas"; exit 1; }
ID="$NN-$SLUG"
SHORT=$(echo "$SLUG" | cut -d- -f1 | tr -cd 'a-z0-9' | cut -c1-10)
PREFIX="lab${NN}${SHORT}"
TODAY=$(date +%F)
mv README.md /tmp/aws-labs-template-README.$$ && rm -f /tmp/aws-labs-template-README.$$
mv LAB_README.md README.md
find . -path ./.git -prune -o -path ./assets -prune -o -type f \
  \( -name "*.md" -o -name "*.py" -o -name "*.sh" -o -name "*.yaml" -o -name "*.mmd" -o -name "*.txt" \) -print0 |
  xargs -0 sed -i -e "s/__ID__/$ID/g" -e "s/__NN__/$NN/g" -e "s/__PREFIX__/$PREFIX/g" \
    -e "s/__DATE__/$TODAY/g" -e "s|__TITLE__|$TITLE|g"
rm -f tools/init_lab.sh
chmod +x scripts/*.sh tools/*.sh
if command -v dot >/dev/null && command -v npx >/dev/null && python3 -c "import diagrams" 2>/dev/null; then
  ./tools/render_diagrams.sh
else
  echo "Aviso: diagramas não renderizados (instale requirements-docs.txt, Graphviz e Node.js e rode tools/render_diagrams.sh)"
fi
echo "Lab $ID pronto (prefixo $PREFIX). O nome do repositório deve ser aws-lab-$ID."
echo "Próximos passos: brief e casos de uso no README, estimativa em docs/cost.md,"
echo "e a linha do lab no índice do hub (marciozampiron/aws-labs)."
