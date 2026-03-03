# ---------- Basics ----------
export EDITOR=nvim
export VISUAL=nvim
export PAGER=less

# ---------- PATH ----------
typeset -U path PATH

path=(
  $HOME/.local/bin
  $HOME/bin
  $path
)

# ---------- History ----------
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt appendhistory
setopt sharehistory
setopt hist_ignore_dups
setopt hist_ignore_space

# ---------- Completion ----------
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# ---------- Prompt ----------
eval "$(starship init zsh)"

# ---------- Aliases ----------
alias ll='ls -lah'
alias gs='git status'
alias ..='cd ..'

# ---------- Binds ----------
bindkey  "^[[H"   beginning-of-line
bindkey  "^[[F"   end-of-line
bindkey  "^[[3~"  delete-char
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# ---------- fzf ----------
if [ -f /usr/share/fzf/shell/key-bindings.zsh ]; then
  source /usr/share/fzf/shell/key-bindings.zsh
fi

if [ -f /usr/share/fzf/shell/completion.zsh ]; then
  source /usr/share/fzf/shell/completion.zsh
fi

# ---------- fzf defaults ----------
export FZF_DEFAULT_OPTS="
--height 60%
--layout=reverse
--border
--preview 'bat --style=numbers --color=always {} 2>/dev/null || cat {}'
"

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'

# ---------- fzf nvim launcher ----------
fv() {
  fzf --multi --preview 'bat --style=numbers --color=always {} 2>/dev/null || cat {}' \
      --bind 'enter:execute(nvim {+})'
}

# ---------- Java ----------
export JAVA_HOME=/usr/lib/jvm/java-11-temurin-jdk
path+=($JAVA_HOME/bin)

# ---------- Hadoop ----------
export HADOOP_HOME=$HOME/hadoop-3.4.2
path+=(
  $HADOOP_HOME/bin
  $HADOOP_HOME/sbin
)

export HADOOP_MAPRED_HOME=$HADOOP_HOME
export YARN_HOME=$HADOOP_HOME
export HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop
export HADOOP_COMMON_LIB_NATIVE_DIR=$HADOOP_HOME/lib/native
export HADOOP_OPTS="-Djava.library.path=$HADOOP_HOME/lib/native"
export HADOOP_STREAMING=$HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar
export HADOOP_LOG_DIR=$HADOOP_HOME/logs
export PDSH_RCMD_TYPE=ssh

# ---------- Hadoop classpath ----------
if command -v hadoop >/dev/null 2>&1; then
  export HADOOP_CLASSPATH="$(hadoop classpath)"
fi

source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
