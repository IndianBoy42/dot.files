if status is-interactive
    function last_history_item
        echo $history[1]
    end
    function last_history_item_2
        echo $history[2]
    end
    abbr -a k --position anywhere --function last_history_item
    abbr -a kk --position anywhere --function last_history_item_2
end
