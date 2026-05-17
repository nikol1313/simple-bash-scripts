#!/bin/bash
touch noti.txt
menu_notes () {
    echo -e "if you wanna see all notes type 1:"
    echo -e "if you wanna search word type 2:"
    echo -e "if you wanna add text to your notes type 3:"
    echo -e "if you wanna delete line type 4:"
    echo -e "if you wanna quit type 5:"
    read -r -p "Enter: " answ1

    case "$answ1" in
        1) cat noti.txt ;;
        2) search_word ;;
        3) add_notes ;;
        4) delete_notes ;;
        5) exit 0 ;;
    esac
}

add_notes () {
    read -r -p "Enter a text in your note app: " noti 
    echo "=================================================="
    echo "Your note has been saved"
    echo "=================================================="
    echo "==================================================" >> noti.txt
    echo -e "$( date '+%Y-%m-%d %H:%M:%S') \n$noti" >> noti.txt
}

search_word () {
    echo "==============="
    read -r -p "Enter a word and I will find line in your notes: " wrd
    local x
    x=$(nl noti.txt | grep "$wrd")
    if [[ -n "$x" ]] ; then
        echo "$x"
    else
        echo "The word '$wrd' is not in your notes"
    fi
    echo "==============="
}

delete_notes () {
    echo "=================================================="
    echo "Numbered notes:"
    nl noti.txt
    echo "=================================================="

    read -r -p "Enter the line number you want to delete: " lain

    # Pipeline: number → delete line → strip numbers → overwrite file
    nl noti.txt | sed "${lain}d" | awk '{$1=""; sub(/^ /,""); print}' > noti.txt.new

    read -r -p "Do you want to save the changes? (y/n): " yn
    if [[ "$yn" == "y" ]] ; then
        mv noti.txt.new noti.txt
        echo "File saved"
    else
        rm noti.txt.new
        echo "Okay.. exiting without saving"
        exit 0
    fi
}

main () {
    while true; do
        menu_notes
    done
}

main
