#! /usr/bin/env fish

set SESSION mbrown
if tmux has-session -t $SESSION 2>/dev/null
    tmux attach-session -t $SESSION
else
    tmux new-session -d -s $SESSION -n main
    tmux attach-session -t $SESSION
end
