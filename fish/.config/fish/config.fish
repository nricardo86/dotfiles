set fish_greeting
set -g fish_key_bindings fish_vi_key_bindings
set -gx EDITOR nvim
set -gx BROWSER librewolf
set -gx TERM screen-256color

set -x LESS_TERMCAP_mb (printf '\e[1;35m')
set -x LESS_TERMCAP_md (printf '\e[1;35m')
set -x LESS_TERMCAP_me (printf '\e[0m')
set -x LESS_TERMCAP_se (printf '\e[0m')
set -x LESS_TERMCAP_so (printf '\e[1;30;42m')
set -x LESS_TERMCAP_ue (printf '\e[0m')
set -x LESS_TERMCAP_us (printf '\e[4;1;31m')
set -x LESS_TERMCAP_mr (printf '\e[7m')
set -x LESS_TERMCAP_mh (printf '\e[2m')
set -x LESS_TERMCAP_ZN (printf '\e[74m')
set -x LESS_TERMCAP_ZV (printf '\e[75m')
set -x LESS_TERMCAP_ZO (printf '\e[73m')
set -x LESS_TERMCAP_ZW (printf '\e[75m')
set -x MANPAGER 'less'
set -x MANROFFOPT '-c'
# set -x MANPAGER 'sh -c "col -bx | batcat -plman"'

if type -q eza
    abbr l "eza --icons -lg"
    abbr la "eza --icons -lag"
end
abbr grep "grep --color=auto"
abbr hl "grep -z"
abbr rsync "rsync -avhP"
abbr nmc "nmcli --ask"
abbr wtf "curl --doh-url https://8.8.8.8/dns-query --connect-timeout 5 -fSs4 https://myip.wtf/json 2>/dev/null | jq"
abbr wtf6 "curl --doh-url https://8.8.8.8/dns-query --connect-timeout 5 -fSs6 https://myip.wtf/json 2>/dev/null | jq"
abbr dd "dd status=progress"
abbr cal "ncal -C"
abbr free "free -mh"
abbr df "df -hT"
abbr s "du -hcs"
abbr mkdir "mkdir -pv"
abbr newKey 'gpg-connect-agent "scd serialno" "learn --force" /bye'
abbr reloadAgent 'gpg-connect-agent reloadagent /bye'
abbr wq 'sudo wg-quick'
abbr wg 'sudo wg'
abbr um 'udisksctl mount -b'
abbr uu 'udisksctl unmount -b'
abbr fmu 'fusermount -u'
abbr lp 'lp -o fit-to-page'
abbr update "sudo apt update && sudo apt upgrade -q && flatpak upgrade -y"
abbr install "sudo apt install"
abbr remove "sudo apt autoremove --purge"
abbr mu mullvad
abbr mus "mullvad status -v"
abbr muc "mullvad connect"
abbr mud "mullvad disconnect"
abbr mur "mullvad reconnect"
abbr msplit "mullvad split-tunnel add $fish_pid"
abbr ta tailscale
abbr tas "tailscale status"
abbr tau "tailscale up"
abbr tad "tailscale down"
abbr i swayimg
abbr img chafa
abbr b batcat
abbr bat batcat
abbr bc "bc -l"
abbr pff "pass ff"
abbr p2fa "pass 2fa"
abbr gp "git add . && git commit && git push"
abbr gs "git status -s"
abbr gd "git diff"
abbr gl "git log --oneline --graph --all"
abbr lg lazygit
abbr fd "fd --type f --hidden --exclude .git --exclude node_modules"
abbr fp "fd --type f --hidden --exclude .git --exclude node_modules | fzf-tmux -p --preview='batcat --color=always {}'"
abbr fe "fd --type f --hidden --exclude .git --exclude node_modules | fzf-tmux -p | xargs nvim"
abbr fileext "find . -type f | awk -F \".\" '{ print \$(NF) }' | sort -u"
abbr peso "websocat ws://10.0.35.11:33001"


function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

#initializing zoxide and fzf
zoxide init fish | source
fzf --fish | source
fzf_configure_bindings
fnm env --use-on-cd --shell fish | source

#Start Hyprland
if uwsm check may-start >/dev/null && [ "$XDG_VTNR" -eq 1 ]
    exec uwsm start hyprland.desktop
end

# opencode
fish_add_path /home/ricardo/.opencode/bin

