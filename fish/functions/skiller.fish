function killer
    pgrep -f $argv[1] | xargs sudo kill -KILL
end
