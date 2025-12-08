if (( ! $+commands[fzf] )); then
  return
fi

export FZF_DEFAULT_OPTS="\
--height 40% \
--reverse \
--border \
--color border:255 \
--cycle"

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:500 {}'"
source <(fzf --zsh)

if command -v fd >/dev/null 2>&1; then
    # Use fd (https://github.com/sharkdp/fd) for listing path candidates.
    # - The first argument to the function ($1) is the base path to start traversal
    # - See the source code (completion.{bash,zsh}) for the details.
    _fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" . "$1"
    }

    # Use fd to generate the list for directory completion
    _fzf_compgen_dir() {
    fd --type d --hidden --follow --exclude ".git" . "$1"
    }
fi