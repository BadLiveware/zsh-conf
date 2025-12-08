if [ -z $HISTFILE ]; then
    HISTFILE=$HOME/.zsh_history
fi
HISTSIZE=100000
SAVEHIST=100000

setopt EXTENDED_HISTORY          # Write the history file in the ":start:elapsed;command" format.
setopt INC_APPEND_HISTORY        # Write to the history file immediately, not when the shell exits.
setopt SHARE_HISTORY             # Share history between all sessions.
setopt HIST_EXPIRE_DUPS_FIRST    # Expire duplicate entries first when trimming history.
setopt HIST_IGNORE_DUPS          # Don\'t record an entry that was just recorded again.
setopt HIST_IGNORE_ALL_DUPS      # Delete old recorded entry if new entry is a duplicate.
setopt HIST_FIND_NO_DUPS         # Do not display a line previously found.
setopt HIST_IGNORE_SPACE         # Don\'t record an entry starting with a space.
setopt HIST_SAVE_NO_DUPS         # Don\'t write duplicate entries in the history file.
setopt HIST_REDUCE_BLANKS        # Remove superfluous blanks before recording entry.


# do nothing if fzf is not installed
(( ! $+commands[fzf] )) && return

fzf_history_search() {
  setopt localoptions extendedglob

  # Show history like:  1234  kubectl get ...
  # -l: list
  # -i: ignore case when searching
  # "0" range: whole history
  local selected
  selected=$(fc -li 0 | fzf +s +m -x -e -q "$BUFFER") || return

  # Get the first “word” – the history index
  local num
  num=${${(z)selected}[1]}

  # Fetch that history entry into BUFFER, with real newlines etc.
  zle vi-fetch-history -n "$num"
  zle end-of-line
  zle reset-prompt
}

zle -N fzf_history_search
bindkey '^R' fzf_history_search
