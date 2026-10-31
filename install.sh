#!/usr/bin/env bash
# Installateur "Minecraft 26.3 - Beau & Fluide" (macOS / Linux)
# Telecharge les mods / packs depuis Modrinth (hash verifie), puis applique les reglages.
# Usage : bash install.sh [--game-dir CHEMIN] [--keep-options] [--no-prompt]
set -u

HERE="$(cd "$(dirname "$0")" && pwd)"
GAME_DIR=""
KEEP_OPTIONS=0
NO_PROMPT=0

while [ $# -gt 0 ]; do
  case "$1" in
    --game-dir) GAME_DIR="$2"; shift 2 ;;
    --keep-options) KEEP_OPTIONS=1; shift ;;
    --no-prompt) NO_PROMPT=1; shift ;;
    *) echo "Option inconnue : $1"; exit 1 ;;
  esac
done

c_cyan() { printf '\n\033[36m==> %s\033[0m\n' "$1"; }
c_ok()   { printf '\033[32m%s\033[0m\n' "$1"; }
c_err()  { printf '\033[31m%s\033[0m\n' "$1"; }

command -v curl >/dev/null 2>&1 || { c_err "curl est requis."; exit 1; }
if command -v sha512sum >/dev/null 2>&1; then
  sha512() { sha512sum "$1" | cut -d' ' -f1; }
else
  sha512() { shasum -a 512 "$1" | cut -d' ' -f1; }
fi

c_ok "=== Minecraft 26.3 - Beau & Fluide ==="
echo "Minecraft 26.3 + Fabric Loader 0.19.5"

# --- 1. Choix du dossier du jeu --------------------------------------------
case "$(uname -s)" in
  Darwin) MC="$HOME/Library/Application Support/minecraft" ;;
  MINGW*|MSYS*|CYGWIN*) MC="${APPDATA:-$HOME}/.minecraft" ;;
  *) MC="$HOME/.minecraft" ;;
esac

if [ -z "$GAME_DIR" ]; then
  CANDIDATES=()
  if [ -d "$MC/versions" ]; then
    for d in "$MC/versions"/*/; do
      [ -d "$d" ] || continue
      v="$(basename "$d")"
      if [ -f "$d$v.json" ] && grep -q fabricmc "$d$v.json" 2>/dev/null; then
        CANDIDATES+=("${d%/}")
      fi
    done
  fi
  [ -d "$MC" ] && CANDIDATES+=("$MC")

  echo ""
  echo "Dans quel dossier installer ?"
  i=1
  for c in ${CANDIDATES[@]+"${CANDIDATES[@]}"}; do echo "  [$i] $c"; i=$((i + 1)); done
  echo "  [A] Autre dossier (coller le chemin)"
  printf "Ton choix : "
  read -r choice < /dev/tty
  if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "${#CANDIDATES[@]}" ]; then
    GAME_DIR="${CANDIDATES[$((choice - 1))]}"
  else
    printf "Chemin du dossier du jeu : "
    read -r GAME_DIR < /dev/tty
  fi
fi

[ -d "$GAME_DIR" ] || { c_err "Dossier introuvable : $GAME_DIR"; exit 1; }
echo "Dossier choisi : $GAME_DIR"

if [ "$NO_PROMPT" -eq 0 ] && pgrep -f 'net.fabricmc|net.minecraft' >/dev/null 2>&1; then
  c_err "Minecraft semble ouvert. Ferme le jeu avant de continuer."
  printf "Appuie sur Entree une fois le jeu ferme..."
  read -r _ < /dev/tty
fi

# --- 2. Sauvegarde ---------------------------------------------------------
BACKUP="$GAME_DIR/backup-$(date +%Y-%m-%d_%H%M)"
c_cyan "Sauvegarde de l'existant dans $BACKUP"
mkdir -p "$BACKUP"
[ -d "$GAME_DIR/mods" ] && mv "$GAME_DIR/mods" "$BACKUP/mods"   # install propre : anciens mods mis de cote
[ -d "$GAME_DIR/config" ] && cp -R "$GAME_DIR/config" "$BACKUP/config"
[ -f "$GAME_DIR/options.txt" ] && cp "$GAME_DIR/options.txt" "$BACKUP/options.txt"

# --- 3. Telechargements ----------------------------------------------------
TOTAL=$(grep -c . "$HERE/files.tsv")
c_cyan "Telechargement de $TOTAL fichiers depuis Modrinth"
n=0
FAILED=""
while IFS="$(printf '\t')" read -r dir name sha url title; do
  [ -n "$dir" ] || continue
  n=$((n + 1))
  mkdir -p "$GAME_DIR/$dir"
  dest="$GAME_DIR/$dir/$name"
  if [ -f "$dest" ] && [ "$(sha512 "$dest")" = "$sha" ]; then
    echo "  [$n/$TOTAL] $title (deja present)"
    continue
  fi
  ok=0
  for try in 1 2 3; do
    if curl -fsSL -A "mc-26.3-pack-installer" -o "$dest" "$url" && [ "$(sha512 "$dest")" = "$sha" ]; then
      ok=1; break
    fi
    rm -f "$dest"; sleep 2
  done
  if [ "$ok" -eq 1 ]; then c_ok "  [$n/$TOTAL] $title"
  else c_err "  [$n/$TOTAL] ECHEC : $title"; FAILED="$FAILED\n  - $title"
  fi
done < "$HERE/files.tsv"

# --- 4. Reglages -----------------------------------------------------------
c_cyan "Application des reglages"
mkdir -p "$GAME_DIR/config" "$GAME_DIR/shaderpacks"
cp -R "$HERE/overrides/config/." "$GAME_DIR/config/"
cp "$HERE/overrides/shaderpacks/"* "$GAME_DIR/shaderpacks/"
if [ "$KEEP_OPTIONS" -eq 1 ] && [ -f "$GAME_DIR/options.txt" ]; then
  echo "  options.txt conserve (--keep-options)"
else
  cp "$HERE/overrides/options.txt" "$GAME_DIR/options.txt"
  echo "  options.txt applique (touches, video, packs actives)"
fi

# --- 5. Bilan --------------------------------------------------------------
echo ""
if [ -n "$FAILED" ]; then
  c_err "Termine avec des echecs. Relance le script pour reessayer :"
  printf "%b\n" "$FAILED"
else
  c_ok "Installation terminee !"
fi
echo "Ancienne config sauvegardee dans : $BACKUP"
echo "Lance la version Fabric 26.3 dans ton launcher."
