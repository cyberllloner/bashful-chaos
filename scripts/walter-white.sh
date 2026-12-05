#!/bin/bash

# Author: Hosein
# GitHub: https://github.com/cyberllloner

lines=(
    "Say my name."
    "I am the one who knocks!"
    "I am the danger."
    "I won."
    "I watched Jane die. I was there. And I watched her die."
    "If you don't know who I am, then maybe your best course would be to tread lightly."
    "I... I would like to speak to the agent in charge of the Walter White investigation."
    "Skyler? Where is the money?!"
    "I'm not in the meth business. I'm in the empire business."
    "I liked it. I was good at it. And... I was really... I was alive."
    "Ever since my diagnosis, I sleep just fine."
    "I am awake."
    "I know you despise me... but I'm willing to bet there's a man that you hate even more."
    "I choose not to do it."
    "It can be done exactly as I want it. The only question is, are you the man to do it?"
    "No, if we're gonna go that way, you'll need something more than a point-and-shoot. You'll need a rifle."
    "Restrain this!"
    "No, no, this... this whole thing, all of this... It's all about me."
    "Your meth is good Jesse. As good as mine."
    "Smoking marijuana, eating Cheetos, and masturbating do not constitute 'plans' in my book."
    "Because It Was Illegal."
    "This fly, or any other fly, for that matter, cannot be in our lab."
    "This Genius Of Yours... Maybe He's Still Out There."
    "Who are you talking to right now? Who is it you think you see?"
    "We're done when I say we're done."
    "I forgive you."
    "You might want to hold off."
    "Stay out of my territory."
    "Run."
    "This is not meth."
    "Never give up control. Live life on your own terms."
    "You know the business, and I know the chemistry."
    "I did it for me. I liked it. I was good at it."
    "Chemistry is the study of change."
    "I have spent my whole life scared."
)

art=$(cat <<'EOF'
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠋⠉⠉⠁⠀⠀⠀⠀⠉⠉⠙⠛⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠳⠄⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⠿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠻⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⡿⠟⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣽⣿⣿⣿⣿⣿⣿
⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣴⣶⣄⣴⢶⣶⣺⣆⣶⣦⣖⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣟⣛⣻⣦⣆⢉⠙⣿⡏⣿⠐⣷⠀⠀⡀⠀⠀⣠⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣦⣤⣀⠀⠀⠻⢿⣿⡿⠛⠋⠉⠛⠛⠛⠋⠀⡆⠉⠁⠉⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⣼⢦⢠⣄⡀⠀⠀⢈⠀⠀⠀⣠⠀⣤⠀⠀⠀⢠⠀⠀⠀⢀⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄⠋⠈⠘⣿⣧⢷⢀⣿⣦⣤⣶⠇⣰⣿⡀⠀⠀⠘⢗⢀⣴⡟⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⠀⠸⡇⢻⣿⣦⣌⣛⠛⠛⣉⢴⣿⣿⣧⠀⠀⠠⣌⠉⠁⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠑⠀⠈⣽⣿⣿⣿⣿⠏⣠⠛⠛⠛⠏⠀⠀⠀⠈⠇⠀⢰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⠀⣿⣷⣼⡿⠏⠈⠉⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⢿⢰⣇⠔⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⢀⡄⠈⣿⡄⠀⠀⢶⡿⠟⠛⠛⠃⠀⠀⠀⠀⢰⣿⣿⣿⠿⠿⠿⠿⠿⠿⠿⠿⠿⣿⣿⣿
⣿⣿⣿⣿⣿⣿⣿⣯⡽⠋⠀⠀⠀⠀⣿⣦⡘⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣀⣀⣀⣠⡄⣤⣤⣤⣤⣴⣷⣿⣿
⠷⠺⠿⠛⠓⠛⠓⠂⠀⠀⠀⠀⠀⠀⠹⣿⣿⣆⠀⠀⠀⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⢹⠁⠚⠋⠹⢆⠈⣽⠟⢲⣿⣿⣿⣿⡟
⣁⣀⠃⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣦⣀⡀⠀⠀⠀⠀⠀⠀⠀⣾⠀⠀⠀⡀⠀⢿⡿⠋⠀⠀⠀⠀⠻⣿⣻⡟⠷
⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⠇⠀⠀⠀⠀⠀⣠⡏⠀⠀⠀⠇⠀⠀⠀⠀⠀⣄⠀⠀⠀⠋⠉⢿⣿
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠋⠀⠀⠸⠂⠀⢰⡿⠁⠀⠀⠀⢂⠀⠀⠀⠀⠀⠀⠘⠂⠀⠀⠀⠀⣹
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠘⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠻
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠀⠀⠀⠀⠀⠘⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
EOF
)

# restore terminal on exit
cleanup() {
    tput cnorm 2>/dev/null
    printf '\n'
    exit 0
}
trap cleanup INT TERM

# hide cursor while looping
tput civis 2>/dev/null

while true; do
    clear 2>/dev/null || printf '\033c'
    printf '%s\n\n' "$art"
    printf '  %s\n' "${lines[RANDOM % ${#lines[@]}]}"
    # wait up to 5s; any key skips to the next quote
    read -r -t 5 -n 1 -s && continue
done