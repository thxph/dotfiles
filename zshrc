# Path to your oh-my-zsh configuration.
export ZSH=$HOME/.oh-my-zsh

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
export ZSH_THEME="tessa"

# Set to this to use case-sensitive completion
# export CASE_SENSITIVE="true"

# Comment this out to disable weekly auto-update checks
# export DISABLE_AUTO_UPDATE="true"

# Uncomment following line if you want to disable colors in ls
# export DISABLE_LS_COLORS="true"

# Uncomment following line if you want to disable autosetting terminal title.
# export DISABLE_AUTO_TITLE="true"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Example format: plugins=(rails git textmate ruby lighthouse)
plugins=(
    golang \
    lol \
    compleat \
    history \
    scd \
    aws \
    docker \
    colored-man-pages \
    zsh-navigation-tools \
    colorize \
    extract \
    python \
    git \
    vi-mode \
    zsh-syntax-highlighting \
    thxph-fzf \
    thanh)
if uname | grep Darwin >> /dev/null; then
    plugins+=(macos)
elif uname | grep Linux >> /dev/null; then
    plugins+=(copypath copyfile copybuffer)
fi

if [ -f $HOME/.zshrc-tlocal ]; then
    source $HOME/.zshrc-tlocal
fi

source $ZSH/oh-my-zsh.sh

# Customize to your needs...
#export PATH=/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/bin:/usr/texbin:/usr/X11/bin

#zprof

# use load-nvm() instead of this
#export NVM_DIR="$HOME/.config/nvm"
#[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
#[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Added by Antigravity
export PATH="/Users/thxph/.antigravity/antigravity/bin:$PATH"

# gh uses the Keychain token "gh-<owner>", where <owner> is the GitHub owner in the repo's origin URL.
# If that item does not exist, gh uses its saved token. An existing GH_TOKEN always wins.
# To add a token: security add-generic-password -a "$USER" -s gh-<owner> -w
if [[ $OSTYPE == darwin* ]]; then
  gh() {
    local url item token
    url=$(git remote get-url origin 2>/dev/null)
    # gh refuses to change saved logins while GH_TOKEN is set.
    if [[ -n $GH_TOKEN || $url != *github.com[:/]*/* ]] ||
       [[ $1 == auth && $2 == (login|logout|refresh|switch) ]]; then
      command gh "$@"
      return
    fi
    item=gh-${${url#*github.com[:/]}%%/*}
    token=$(security find-generic-password -s $item -w 2>/dev/null)
    case $? in
      0) GH_TOKEN=$token command gh "$@" ;;
      44) command gh "$@" ;; # errSecItemNotFound
      *) echo "gh: cannot read $item from the Keychain" >&2; return 1 ;;
    esac
  }
fi
