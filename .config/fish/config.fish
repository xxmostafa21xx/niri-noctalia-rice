source /usr/share/cachyos-fish-config/cachyos-config.fish

# Kitty + Fish rice extras
if status is-interactive
    # Modern ls via eza
    if type -q eza
        alias ls='eza --icons --group-directories-first'
        alias ll='eza -la --icons --group-directories-first --git'
        alias lt='eza --tree --level=2 --icons'
    end

    # Modern cat via bat
    if type -q bat
        alias cat='bat --paging=never'
    end

    # Quick rice helpers
    alias ff='fastfetch'
    alias rice-push='git -C ~/niri-noctalia-rice push'

    # fzf keybindings (Ctrl+R history, Ctrl+T files)
    if type -q fzf
        fzf --fish | source
    end

    # zoxide smart cd (z <dir>)
    if type -q zoxide
        zoxide init fish | source
    end

    # atuin synced/searchable shell history
    if type -q atuin
        atuin init fish | source
    end

    # lazygit shortcut
    if type -q lazygit
        alias lg='lazygit'
    end
end

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
