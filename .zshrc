
# Only run in interactive shells
[[ -o interactive ]] || return


# Fastfetch (once per interactive shell startup)
if [[ -o interactive ]] && command -v fastfetch &>/dev/null; then
    fastfetch
    echo
fi

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Navigation
setopt AUTO_CD

# Autocompletion
autoload -Uz compinit
compinit

# Plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# PATH
export PATH="/opt/brew/bin:$PATH"
export PATH="$HOME/.wakatime:$PATH"
export PATH="$PATH:/home/huangk/.local/bin"

# Zsh functions
export FPATH="/opt/brew/share/zsh/site-functions:$FPATH"

# Aliases
alias ls='eza --icons'
alias ll='eza -lah --icons'
alias cat='bat'
alias kicad='GDK_BACKEND=x11 kicad'

# Prompt
eval "$(starship init zsh)"

# Directory jumping
eval "$(zoxide init zsh)"

# Terminal WakaTime
eval "$(terminal-wakatime init)"

# Wallpaper (swww/awww + pywal)
swal() {
    local image="$1"
    awww img ~/dotfiles/desktop/walls/"$image.png"
    wal -i ~/dotfiles/desktop/walls/"$image.png" --cols16
}

# Q30 Bluetooth toggle
q30() {
    local mac="E8:EE:CC:DF:F9:23"

    if bluetoothctl info "$mac" | grep -q "Connected: yes"; then
        bluetoothctl disconnect "$mac"
    else
        bluetoothctl connect "$mac"
    fi
}

# C40i Bluetooth toggle
c40i() {
    local mac="F4:9D:8A:6E:10:C1"

    if bluetoothctl info "$mac" | grep -q "Connected: yes"; then
        bluetoothctl disconnect "$mac"
    else
        bluetoothctl connect "$mac"
    fi
}


