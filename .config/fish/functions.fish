function copy
    set count (count $argv | tr -d \n)
    if test "$count" = 2; and test -d "$argv[1]"
        set from (echo $argv[1] | trim-right /)
        set to (echo $argv[2])
        command cp -r $from $to
    else
        command cp $argv
    end
end

function mc
    mkdir -p $argv[1] && cd $argv[1]
end

function fish_greeting
end

function last_history_item
    echo $history[1]
end
