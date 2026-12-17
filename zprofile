#!/usr/bin/env zsh

# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:$HOME/.docker/bin"
# End of Docker Desktop section.

if uname | grep Darwin >> /dev/null; then
    # override path order in /etc/zprofile
    path=( $path_prepend $path $path_append)
    typeset -U path
fi
