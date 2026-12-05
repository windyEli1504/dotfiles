#!/bin/sh
set -eu

CDPATH='' cd -- "$(dirname -- "$0")"

# Stow all package directories (--no-folding)
set --
for d in */; do
    [ -d "$d" ] && set -- "$@" "${d%/}"
done
stow --no-folding -R -t "$HOME" "$@"

# Install JetBrainsMono Nerd Font and remove archive
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMono"
TAR="/tmp/JetBrainsMono.tar.xz"
mkdir -p "$FONT_DIR"
curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" -o "$TAR"
tar -xJf "$TAR" -C "$FONT_DIR"
rm -f "$TAR"
command -v fc-cache >/dev/null && fc-cache -f "$FONT_DIR"

# Install mise and tools from stowed config
curl -fsSL https://mise.run | sh
export PATH="$HOME/.local/bin:$PATH"
mise install

tldr --update

# Set fish as default shell and launch it
if FISH="$(command -v fish)"; then
    grep -qxF "$FISH" /etc/shells || printf '%s\n' "$FISH" | sudo tee -a /etc/shells >/dev/null
    sudo usermod -s "$FISH" "${USER:-$(id -un)}"
    exec "$FISH" -l
fi
