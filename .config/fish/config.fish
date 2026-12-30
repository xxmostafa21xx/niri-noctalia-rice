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
    function rice-push --description 'Stage, commit, and push ~/niri-noctalia-rice'
        set -l repo "$HOME/niri-noctalia-rice"
        set -l msg "$argv"
        if test -z "$msg"
            set msg "Update rice ($(date '+%Y-%m-%d %H:%M'))"
        end
        git -C "$repo" add -A
        if git -C "$repo" diff --cached --quiet
            echo "No uncommitted changes in $repo"
        else
            git -C "$repo" commit -m "$msg"
        end
        git -C "$repo" push
    end
    alias pacreview="$HOME/.local/bin/pacreview"
    alias rice-apply-patches="$HOME/.local/bin/rice-apply-patches"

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

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
