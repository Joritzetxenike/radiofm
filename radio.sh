#!bin/bash

STATIONS_FILE="emisoras.txt"
 menu()
 {
    clear
    echo "=================="
    echo

    index=1
    while IFS="|" read -r name url; do
        echo "$index) $name"
        index=$((index + 1))
    done < "$STATIONS_FILE"

    echo "0) Salir"
    echo "=================="
 }

reproductor()
{
    choice="$1"
    index=1

    while IFS="|" read -r name url; do
        if [ "$index" = "$choice" ]; then
            echo
            echo "▶ Reproduciendo: $name"
            echo "Pulsa Ctrl+C para parar"
            echo
            mpv --no-video --msg-level=all=no "$url"
            return
        fi
        index=$((index + 1))
    done < "$STATIONS_FILE"

    echo "Opción no válida"
    sleep 1
}

while true;
do
    menu
    printf "Elige una emisora: "
    read user_choice
    [ "$user_choice" = "0" ] && exit 0

    reproductor "$user_choice"
done