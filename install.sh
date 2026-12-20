#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.dotfiles-backup/$STAMP"

for dir in hypr waybar mako matugen; do
    src="$DOTFILES/.config/$dir"
    dst="$HOME/.config/$dir"

    if [ ! -e "$src" ]; then
        echo "Skipping missing source: $src"
        continue
    fi

    if [ -L "$dst" ]; then
        rm "$dst"
    elif [ -e "$dst" ]; then
        mkdir -p "$BACKUP/.config"
        mv "$dst" "$BACKUP/.config/$dir"
        echo "Backed up $dst -> $BACKUP/.config/$dir"
    fi

    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "Linked $dst -> $src"
done

echo
echo "Done. Backups (if any): $BACKUP"
