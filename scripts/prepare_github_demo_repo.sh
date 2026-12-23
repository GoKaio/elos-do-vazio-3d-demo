#!/usr/bin/env bash
# Prepara o repositório local do GitHub para a Demo 3D de Elos do Vazio.
# NÃO executa git push automaticamente — exibe os comandos finais para publicação.
set -euo pipefail

GITHUB_USER="${1:-<SEU_USUARIO>}"
REPO_NAME="${2:-elos-do-vazio-3d-demo}"
TAG="${3:-v0.1.0-demo}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
RELEASE_DIR="$(cd "$REPO_DIR/.." && pwd)"

if [[ ! -d "$REPO_DIR/.git" ]]; then
  git -C "$REPO_DIR" init -b main
fi

echo "=== Próximos comandos para publicar no GitHub ==="
cat <<EOF
cd "$REPO_DIR"
git add .
git commit -m "feat: release inicial da Demo 3D de Elos do Vazio ($TAG)"
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git
git push -u origin main

gh release create "$TAG" \\
  "$RELEASE_DIR/ElosDoVazio_3D_Demo_Windows.zip" \\
  "$RELEASE_DIR/ElosDoVazio_3D_Demo_Windows.zip.sha256" \\
  "$RELEASE_DIR/ElosDoVazio_3D_Demo_Trailer.mp4" \\
  --title "Elos do Vazio 3D — Demo ($TAG)" \\
  --notes-file "$REPO_DIR/CHANGELOG_DEMO.md"
EOF
