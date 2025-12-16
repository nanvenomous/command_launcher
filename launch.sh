#!/usr/bin/env bash

# terminal='alacritty'
# terminal='ghostty'
# terminal='st'
terminal='kitty'

${terminal} -e $SHELL \
  -c 'INIT_CMD="echo hello" $SHELL'
