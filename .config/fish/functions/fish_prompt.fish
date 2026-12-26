function fish_prompt
    set -l last_status $status

    # Directory
    set_color --bold b4befe
    echo -n (prompt_pwd)
    set_color normal

    # Git branch + dirty indicator
    set -l branch (git branch --show-current 2>/dev/null)
    if test -n "$branch"
        set_color cba6f7
        echo -n "  $branch"
        if test -n (git status --porcelain 2>/dev/null | string collect)
            set_color f9e2af
            echo -n "*"
        end
        set_color normal
    end

    # Prompt arrow (green on ok, red on error)
    echo ""
    if test $last_status -eq 0
        set_color --bold a6e3a1
        echo -n "❯ "
    else
        set_color --bold f38ba8
        echo -n "✗ "
    end
    set_color normal
end
