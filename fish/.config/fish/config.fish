fish_add_path -g ~/.local/bin

set -g fish_greeting

if status is-interactive
    alias ls="eza --icons --group-directories-first"
    alias ll="eza -la --icons --group-directories-first"
    alias tree="eza --tree --icons"
    alias cat="bat -pp"

    fastfetch
end
