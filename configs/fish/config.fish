# Commands to run in interactive sessions can go here
if status is-interactive
    # No greeting
    set fish_greeting

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end
    
    # Colors
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # Aliases

    # Clear
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"

    # Common commands
    alias ll 'eza -lah --icons'
    alias la 'eza -a --icons'
    alias l 'eza --icons'
    alias .. 'cd ..'
    alias ... 'cd ../..'
    alias .... 'cd ../../..'

    # Pacman
    alias pacman-update 'sudo pacman -Syu'
    alias pac-install 'sudo pacman -S'
    alias pac-remove 'sudo pacman -Rns'
    alias pac-search 'pacman -Ss'
    alias pac-info 'pacman -Qi'

    # Yay / AUR
    alias aur-install 'yay -S'
    alias aur-remove 'yay -Rns'
    alias aur-search 'yay -Ss'
    alias aur-update 'yay -Syu'

    # System
    alias update 'yay -Syu'
    alias ff fastfetch
    alias bt btop
    alias df 'df -h'
    alias du 'du -sh'

    # Git
    alias gs 'git status'
    alias ga 'git add'
    alias gc 'git commit'
    alias gp 'git push'
    alias gl 'git log --oneline --graph --decorate'
    alias gd 'git diff'

    # Arch setup repo
    alias setup 'cd ~/arch-setup'
    alias setup-status 'cd ~/arch-setup; git status'

    # Fish
    alias fishconfig 'nano ~/.config/fish/config.fish'
    alias reloadfish 'source ~/.config/fish/config.fish'

    # Existing
    alias pamcan pacman
    alias q 'qs -c ii'

    if test "$TERM" != "linux"
        alias ls 'eza --icons'
    end

    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end
end
