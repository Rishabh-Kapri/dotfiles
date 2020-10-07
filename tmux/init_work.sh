#!/bin/bash

project=${1:-0} # 0: flytnow, 1: flytware, 2: flytadmin
startApp=${2:-0}

projectPathFe=~/work/flytnow
projectPathBe=~/work/flytnowapi

if [ $project == 1 ]; then
  projectPathFe=~/work/flytware
  projectPathBe=~/work/flytwareapi
elif [ $project == 2 ]; then
  projectPathFe=~/work/flytnowadmin
  projectPathBe=~/work/flytnowapi
fi

tmux new-session -d
tmux rename-window -t 1 "FE"
tmux new-window -n "BE"
tmux select-window -t 1
tmux send-keys "cd ${projectPathFe}" C-m
tmux split-window -c $projectPathFe -h
tmux send-keys 'git fetch origin' C-m
tmux split-window -c $projectPathFe -v
if [ $startApp == 1 ]; then
  tmux send-keys 'ng serve' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux select-window -t 2
tmux send-keys "cd ${projectPathBe}" C-m 
tmux split-window -c $projectPathBe -h
tmux send-keys 'git fetch origin' C-m
if [ $startApp == 1 ]; then
  tmux send-keys 'node app' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux new-window -n "vitals" 'htop'
tmux select-window -t 1
tmux attach-session
