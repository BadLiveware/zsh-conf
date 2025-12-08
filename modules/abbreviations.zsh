export ABBR_QUIET=1
export ABBR_FORCE=1

abbr g="git"
abbr gs="git status"
abbr ga="git add"
abbr gc="git commit"
abbr gp="git push"
abbr l="exa -l"
abbr la="exa -lA"
abbr ll="exa -lA"

bindkey " " abbr-expand-and-space
bindkey "^M" abbr-expand-and-accept

ZSH_HIGHLIGHT_REGEXP=('^[[:blank:][:space:]]*('${(j:|:)${(k)ABBR_REGULAR_USER_ABBREVIATIONS}}')$' fg=blue)
ZSH_HIGHLIGHT_REGEXP+=('\<('${(j:|:)${(k)ABBR_GLOBAL_USER_ABBREVIATIONS}}')$' fg=yellow)
