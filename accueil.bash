[[ -r "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
PS1='\n\[\e[1;97m\]╭─ \u\[\e[0;90m\]@\[\e[1;97m\]\h\[\e[0;90m\] in \[\e[1;97m\]\w\n╰─ ❯ \[\e[0m\]'
if [[ -t 1 ]] && command -v fastfetch >/dev/null; then
    logo="$HOME/.config/kitty/dessin.txt"
    (( COLUMNS < 104 )) && logo=none
    printf '\n'
    fastfetch --logo "$logo" --logo-padding-right 2 --color white --separator ' : ' \
        --structure title:separator:os:host:kernel:uptime:packages:shell:display:de:wm:terminal:terminalfont:cpu:gpu:memory:disk:locale
    unset logo
fi
