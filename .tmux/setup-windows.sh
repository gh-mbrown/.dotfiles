SESSION="mbrown"
if tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux attach-session -t "$SESSION"
else
    tmux new-session -d -s "$SESSION"
    tmux attach-session -t "$SESSION"
fi
