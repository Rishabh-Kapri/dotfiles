#!/bin/bash

numWin=${1:-1}
startApp=${2:-0}

tmux new-session -d
tmux split-window -h
if [ $numWin == 2 ]; then
  tmux send-keys 'cd work/flytnowapi' C-m 
  tmux send-keys 'code .' C-m
  tmux send-keys 'clear' C-m
  tmux send-keys 'git fetch origin' C-m 
  if [ $startApp == 1 ]; then
    tmux send-keys 'node app' C-m
  fi
fi
tmux select-pane -L
tmux send-keys 'cd work/flytnow' C-m 
tmux send-keys 'code .' C-m
tmux send-keys 'clear' C-m
tmux send-keys 'git fetch origin' C-m
if [ $startApp == 1 ]; then
  tmux send-keys 'ng serve' C-m
fi
tmux attach-session
