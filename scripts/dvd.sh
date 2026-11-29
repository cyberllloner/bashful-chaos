#!/usr/bin/bash

# Author: Hosein
# GitHub: https://github.com/cyberllloner

set -u

cleanup() {
    tput cnorm 2>/dev/null || true
    printf '\e[0m\e[2J\e[H'
    exit 0
}

main() {
    local cols rows
    cols=$(tput cols 2>/dev/null || echo 80)
    rows=$(tput lines 2>/dev/null || echo 24)

    local w=11 h=3
    local maxx=$(( cols - w ))
    local maxy=$(( rows - h ))
    (( maxx < 0 )) && maxx=0
    (( maxy < 0 )) && maxy=0

    local x=$(( (cols - w) / 2 ))
    local y=$(( (rows - h) / 2 ))
    (( x < 0 )) && x=0
    (( y < 0 )) && y=0
    (( x > maxx )) && x=$maxx
    (( y > maxy )) && y=$maxy

    local dx=1 dy=1
    local top='┌───────┐' mid='│  DVD  │' bot='└───────┘'

    trap cleanup INT TERM
    tput civis 2>/dev/null || true
    printf '\e[2J\e[H'

    while :; do
        local color=$(( RANDOM % 6 + 31 ))
        local buf=$'\e[H' r pad content

        for ((r = 0; r < rows; r++)); do
            content=""

            if (( r == y )); then
                content=$top
            elif (( r == y + 1 )); then
                content=$mid
            elif (( r == y + 2 )); then
                content=$bot
            fi

            if [[ -n $content ]]; then
                printf -v pad '%*s' "$x" ''
                buf+="$pad"$'\e['"$color"'m'"$content"$'\e[0m'
            fi

            # Clear the rest of this line so old logo positions do not smear.
            buf+=$'\e[K'

            # Do not print a newline after the last row, or the terminal scrolls.
            if (( r < rows - 1 )); then
                buf+=$'\n'
            fi
        done

        printf '%s' "$buf"

        x=$(( x + dx ))
        y=$(( y + dy ))

        if (( x <= 0 )); then x=0; dx=1; fi
        if (( x >= maxx )); then x=$maxx; dx=-1; fi
        if (( y <= 0 )); then y=0; dy=1; fi
        if (( y >= maxy )); then y=$maxy; dy=-1; fi

        sleep 0.1
    done
}

main "$@"
