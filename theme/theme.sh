#!/bin/sh
# theme.sh — switch the active color scheme (repo tool; run as ./theme/theme.sh).
# Renders theme/schemes/<scheme>.yaml into the "custom" slot for each consumer
# (ghostty, nvim, rex) via the repo's base16 generator, and records the choice
# in theme/current (the active-scheme pointer; git-ignored machine state).
#
#   ./theme/theme.sh <scheme>   activate scheme (resolved to theme/schemes/<scheme>.yaml)
#   ./theme/theme.sh --list     list available schemes, one per line
#   ./theme/theme.sh            print the active scheme and list the available ones
#
# Reload is manual: ghostty via its reload-config keybind, nvim via restart.
# Rex reads no theme file itself: import rex/theme/current (Ghostty format) with
# client.theme.import.

DIR=$(cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(cd -- "$DIR/.." && pwd)
SCHEMES_DIR="$DIR/schemes"
CURRENT="$DIR/current"
BASE16="$ROOT/home/.bin/base16"
NVIM_LUA="$ROOT/home/.config/nvim/lua/theme/current.lua"
GHOSTTY="$ROOT/home/.config/ghostty/themes/current"
REX="$ROOT/home/.config/rex/theme/current"

list() {
    for f in "$SCHEMES_DIR"/*.yaml; do
        [ -e "$f" ] || continue
        basename "$f" .yaml
    done
}

scheme=$1

if [ "$scheme" = "-l" ] || [ "$scheme" = "--list" ]; then
    list
    exit 0
fi

if [ -z "$scheme" ]; then
    printf 'active: %s\n' "$(cat "$CURRENT" 2>/dev/null || echo '(none)')"
    echo 'available:'
    list | sed 's/^/  /'
    exit 0
fi

if [ ! -f "$SCHEMES_DIR/$scheme.yaml" ]; then
    echo "theme.sh: no such scheme: $scheme" >&2
    echo "available: $(list | paste -sd' ' -)" >&2
    exit 1
fi

"$BASE16" lua     "$SCHEMES_DIR/$scheme.yaml" > "$NVIM_LUA" || exit 1
"$BASE16" ghostty "$SCHEMES_DIR/$scheme.yaml" > "$GHOSTTY"  || exit 1
mkdir -p "$(dirname -- "$REX")"
"$BASE16" ghostty "$SCHEMES_DIR/$scheme.yaml" > "$REX"      || exit 1
printf '%s\n' "$scheme" > "$CURRENT"

echo "theme -> $scheme (reload ghostty, import into rex, restart/re-source nvim)"
