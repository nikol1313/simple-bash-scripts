#!/bin/bash

file_age() {
    read -r -p "Enter file names (space-separated, or type exit): " -a file
    if [[ "${file[0]}" == "exit" ]]; then
        echo "Exiting..."
        exit 0
    fi
    for f in "${file[@]}"; do
        if [[ ! -e "$f" ]]; then
            echo "Invalid file: $f"
            exit 1
        fi
    done

    for i in "${file[@]}"; do
        local a o z con hour
        a=$(date +%s)
        o=$(stat -c '%Y' "$i")
        z=$((a - o))
        con=$((z / 86400))
        hour=$((con * 24))

        if ((con < 14)); then
            echo "File $i was modified within 2 weeks: [$con days / $hour hours]"
        else
            echo "File $i was modified over 2 weeks ago: [$con days / $hour hours]"
        fi
    done
}

file_zoma() {
    for i in "${file[@]}"; do
        local biti mb
        biti=$(stat -c '%s' "$i")
        mb=$(echo "scale=5; $biti / 1048576" | bc)
        echo "File $i size: $biti Bytes / $mb MB"
    done
}

main() {
    while true; do
        file_age
        file_zoma
    done
}

main
