[[ $- != *i* ]] && exit


_widget() {
  setopt localoptions pipefail 2> /dev/null
  eval  "$1" | \
    fzf --exact --tiebreak=begin,index --no-sort --no-multi --no-mouse --cycle

  local ret=$?
  echo
  return $ret
}

_hist() {
  LBUFFER="${LBUFFER}$(_widget 'fc -lrn -1000000')"
  local ret=$?
  zle redisplay
  typeset -f zle-line-init >/dev/null && zle zle-line-init
  return $ret
}

zle     -N   _hist
bindkey '^o' _hist

_log() {
  LBUFFER="${LBUFFER}$(_widget 'cat /home/z/dot/zsh/fzf/log.txt')"
  local ret=$?
  zle redisplay
  typeset -f zle-line-init >/dev/null && zle zle-line-init
  return $ret
}

zle     -N   _log
bindkey '^f' _log 

#_fil() {
#  LBUFFER="${LBUFFER}$(_widget 'fd -HIL -d 1')"
#  local ret=$?
#  zle redisplay
#  typeset -f zle-line-init >/dev/null && zle zle-line-init
#  return $ret
#}
#
#zle     -N   _fil 
#bindkey '^F' _fil
