#!/bin/bash

# open morning stand up meet too
usage() {
  echo "Usage: -[options]{a|f|w|s|h}"
  echo "  -a          admin project"
  echo "  -f          flytnow project"
  echo "  -w          flytware project"
  echo "  -s          start BE and FE"
  echo "  -h          print this usage"
}

start=false

while getopts "afwsh" opt; do
  case ${opt} in
  a)
    projectPathFe=~/work/flytnowadmin
    projectPathBe=~/work/flytnowapi
    project=flytadmin
    ;;
  f)
    projectPathFe=~/work/flytnow
    projectPathBe=~/work/flytnowapi
    project=flytnow
    ;;
  w)
    projectPathFe=~/work/flytware
    projectPathBe=~/work/flytwareapi
    project=flytware
    ;;
  s)
    start=true
    ;;
  h)
    usage
    exit 0
    ;;
  \?)
    usage
    exit 0
    ;;
  esac
done

if [ $OPTIND -eq 1 ]; then
  usage
  exit 0
fi

tmux new-session -A -s ${project} -d
tmux rename-window -t 1 "FE"
tmux new-window -n "BE"
tmux select-window -t 1
tmux send-keys "cd ${projectPathFe}" C-m
tmux split-window -c $projectPathFe -h
tmux send-keys 'git fetch origin' C-m
tmux split-window -c $projectPathFe -v
if [ $start == "true" ]; then
  tmux send-keys 'ng serve' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux select-window -t 2
tmux send-keys "cd ${projectPathBe}" C-m 
# split window and send start directory
tmux split-window -c $projectPathBe -h
tmux send-keys 'git fetch origin' C-m
if [ $start == "true" ]; then
  tmux send-keys 'node app' C-m
fi
tmux select-pane -L
tmux send-keys 'nvim' C-m
tmux new-window -n "vitals" 'htop'
tmux select-window -t 1
tmux attach-session
