#!/bin/bash

startApp=${1:-0}

tmux new-session -d
tmux rename-window -t 1 "FE"
tmux new-window -n "BE"
tmux select-window -t 1
tmux send-keys 'cd ~/work/flytnow' C-m
tmux split-window -c ~/work/flytnow -h
tmux send-keys 'git fetch origin' C-m
tmux split-window -c ~/work/flytnow -v
if [ $startApp == 1 ]; then
  tmux send-keys 'ng serve' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux select-window -t 2
tmux send-keys 'cd ~/work/flytnowapi' C-m 
tmux split-window -c ~/work/flytnowapi -h
tmux send-keys 'git fetch origin' C-m
if [ $startApp == 1 ]; then
  tmux send-keys 'node app' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux new-window -n "vitals" 'htop'
tmux select-window -t 1
tmux attach-session
