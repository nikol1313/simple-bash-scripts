#!/bin/bash

menu () {
    echo "===================================================="
    echo -e "Enter the filename to Archive and compress files using the chosen method (gzip, bzip2, xz, or zip).\nalso type which method you wanna use (recommended gzip) 1"
    echo "===================================================="
    echo -e "Display compressed files currently available. 2"
    echo "===================================================="
    echo -e "If you wanna extract any file type 3"
    echo "===================================================="
    echo -e "if you wanna exit type 4"
    echo "===================================================="
    read -r -p "Enter the number:  " answ
    echo "===================================================="
    if [[ "$answ" =~ ^[0-9]+$ ]] ; then
        case $answ in
            1) arccom ;;
            2) list_files ;;
            3) extr ;;
            4) exit 0 ;;
        esac
    else
        echo "wrong option, try again"
        exit 1
    fi 
    sleep 2
}

arccom () {
    list=$(find . -maxdepth 1 -type f | cut -c3- | nl)
    echo "$list"
    echo "===================================================="
    read -r -p "Enter the file name you wanna compress: " file_name
    echo "===================================================="
    echo -e "1) gzip (recommended)\n2) bzip2\n3) xz\n4) zip"
    echo "===================================================="
    read -r -p "Enter the number of method you wanna use: " method
    echo "===================================================="
    if [[ -s "$file_name" ]] ; then
        if [[ "$file_name" == *.* ]] ; then
            raw="${file_name%.*}"
            case "$method" in
                1) tar -czvf "${raw}".tar.gz "$file_name" ;;
                2) tar -cjvf "${raw}".tar.bz2 "$file_name" ;;
                3) tar -cJvf "${raw}".tar.xz "$file_name" ;;
                4) zip "${raw}".zip "$file_name" ;;
            esac
        else
            case "$method" in
                5) tar -czvf "${file_name}".tar.gz "$file_name" ;;
                6) tar -cjvf "${file_name}".tar.bz2 "$file_name" ;;
                7) tar -cJvf "${file_name}".tar.xz "$file_name" ;;
                8) zip "${file_name}".zip "$file_name" ;;
            esac
	fi
    else
        echo "File not found or empty"
    fi
    sleep 2
}

list_files () {
    echo "============================="
    find . -type f -name "*.tar.*" -o -name "*.zip" | nl
    echo "============================="
    sleep 2
}

extr () {
    echo "=================================="
    find . -type f -name "*.tar.*" -o -name "*.zip" | cut -c3- | nl
    echo "=================================="
    read -r -p "Enter the file you wanna extract: " answ1
    echo "=================================="

    if [[ -s $answ1 ]] ; then
        case "$answ1" in
            *.tar.gz)
                tar -xzvf "$answ1"
                rm "$answ1"
                ;;
            *.tar.bz2)
                tar -xjvf "$answ1"
                rm "$answ1"
                ;;
            *.tar.xz)
                tar -xJvf "$answ1"
                rm "$answ1"
                ;;
            *.zip)
                unzip "$answ1"
                rm "$answ1"
                ;;
            *)
                echo "Enter a valid archived and compressed file"
                ;;
        esac
    else
        echo "wrong file or empty, try again."
    fi
    sleep 2
}

main () {
while true; do
        menu
done
}
main
