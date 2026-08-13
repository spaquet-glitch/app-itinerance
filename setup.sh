#!/usr/bin/env bash
#
# setup.sh : outillage local de l'App Itinérance.
#
# La commande `build` produit le répertoire `docs/`, qui est la source servie
# par GitHub Pages (réglage « Deploy from a branch » + dossier `/docs`).
#
# Usage : ./setup.sh <commande>
#

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$ROOT_DIR/mockup"
OUT_DIR="$ROOT_DIR/docs"
PORT="${PORT:-8080}"

info() { printf '\033[0;34m==>\033[0m %s\n' "$*"; }
ok()   { printf '\033[0;32m  ok\033[0m %s\n' "$*"; }
warn() { printf '\033[0;33m  ! \033[0m %s\n' "$*" >&2; }
die()  { printf '\033[0;31merreur:\033[0m %s\n' "$*" >&2; exit 1; }

usage() {
  cat <<'EOF'
App Itinérance : outillage local.

Usage : ./setup.sh <commande>

Commandes :
  build     Construit l'application dans docs/ pour publication GitHub Pages.
  serve     Sert docs/ en local (http://localhost:8080) pour vérifier le build.
  clean     Supprime le répertoire docs/.
  help      Affiche cette aide.

Variables d'environnement :
  PORT      Port utilisé par `serve` (défaut : 8080).

Source du build :
  Si un package.json déclarant un script `build` est présent à la racine, la
  commande délègue à `npm run build` (le build doit alors écrire dans docs/).
  Sinon, elle publie le contenu statique de mockup/.
EOF
}

# Renvoie 0 si un build npm est configuré à la racine.
has_npm_build() {
  [ -f "$ROOT_DIR/package.json" ] || return 1
  command -v npm >/dev/null 2>&1 || return 1
  local script
  script="$(cd "$ROOT_DIR" && npm pkg get scripts.build 2>/dev/null || echo undefined)"
  [ "$script" != "undefined" ] && [ -n "$script" ]
}

reset_out_dir() {
  # Garde-fou : ne jamais effacer autre chose que docs/ sous la racine du dépôt.
  case "$OUT_DIR" in
    "$ROOT_DIR"/*) ;;
    *) die "chemin de sortie inattendu : $OUT_DIR" ;;
  esac
  rm -rf "$OUT_DIR"
  mkdir -p "$OUT_DIR"
}

cmd_build() {
  if has_npm_build; then
    info "Build npm détecté, délégation à « npm run build »"
    reset_out_dir
    (cd "$ROOT_DIR" && npm run build)
  else
    [ -d "$SRC_DIR" ] || die "source introuvable : $SRC_DIR"
    info "Publication du contenu statique de mockup/ vers docs/"
    reset_out_dir
    cp -R "$SRC_DIR"/. "$OUT_DIR"/
  fi

  [ -f "$OUT_DIR/index.html" ] || die "aucun index.html produit dans docs/"

  # Désactive le traitement Jekyll de GitHub Pages (fichiers en _ ignorés sinon).
  touch "$OUT_DIR/.nojekyll"
  ok "$(find "$OUT_DIR" -type f | wc -l) fichiers, $(du -sh "$OUT_DIR" | cut -f1) dans docs/"
  ok "prêt pour GitHub Pages (branche de publication, dossier /docs)"
}

cmd_serve() {
  [ -d "$OUT_DIR" ] || die "docs/ absent, lancer d'abord : ./setup.sh build"
  command -v python3 >/dev/null 2>&1 || die "python3 requis pour la commande serve"
  info "Service de docs/ sur http://localhost:$PORT (Ctrl+C pour arrêter)"
  (cd "$OUT_DIR" && python3 -m http.server "$PORT")
}

cmd_clean() {
  if [ -d "$OUT_DIR" ]; then
    rm -rf "$OUT_DIR"
    ok "docs/ supprimé"
  else
    ok "docs/ déjà absent"
  fi
}

main() {
  case "${1:-help}" in
    build) cmd_build ;;
    serve) cmd_serve ;;
    clean) cmd_clean ;;
    help|-h|--help) usage ;;
    *) usage >&2; die "commande inconnue : $1" ;;
  esac
}

main "$@"
