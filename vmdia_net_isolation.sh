#!/bin/bash

set -eo pipefail

. /etc/os-release
file=$1
verbose=$2
output=""
output_1='
 ⠄ ⣀⡀   ⣀⡀ ⢀⡀ ⠄ ⢀⡀ ⣇⡀   ⢀⣀ ⣇⡀ ⢀⡀ ⡀ ⢀
 ⠇ ⡧⠜   ⠇⠸ ⠣⠭ ⠇ ⣑⡺ ⠇⠸   ⠭⠕ ⠇⠸ ⠣⠜ ⠱⠱⠃
'
output_2='
 ⣀⡀ ⠄ ⣀⡀ ⢀⡀   ⢎⡱   ⢎⡱   ⢎⡱   ⢎⡱      ⢀⣀   ⢇⣸
 ⡧⠜ ⠇ ⠇⠸ ⣑⡺   ⠣⠜ ⠶ ⠣⠜ ⠶ ⠣⠜ ⠶ ⠣⠜   ⠉⠉ ⠣⠤    ⠸
'
output_3='
 ⠄ ⣀⡀      ⡀⣀
 ⠇ ⡧⠜   ⠉⠉ ⠏
'
output_4='
 ⢀⣀ ⡀⢀ ⡀⣀ ⡇      ⡇         ⣀⣀  ⢀⣀ ⡀⢀    ⣰⡀ ⠄ ⣀⣀  ⢀⡀   ⣏⡉   ⣇⡀ ⣰⡀ ⣰⡀ ⣀⡀ ⢀⣀   ⡜  ⡜ ⡀⢀ ⢀⣀   ⡀⣀ ⡀⢀
 ⠣⠤ ⠣⠼ ⠏  ⠣   ⠉⠉ ⠇   ⠉⠉ ⠉⠉ ⠇⠇⠇ ⠣⠼ ⠜⠣ ⠉⠉ ⠘⠤ ⠇ ⠇⠇⠇ ⠣⠭   ⠤⠜   ⠇⠸ ⠘⠤ ⠘⠤ ⡧⠜ ⠭⠕: ⠎  ⠎  ⣑⡺ ⠣⠼ ⠶ ⠏  ⠣⠼
'
output_5='
 ⠄ ⣀⡀ ⣰⡁ ⢀⡀
 ⠇ ⠇⠸ ⢸  ⠣⠜
'
commands() {

        echo "OS: $PRETTY_NAME"
        output_1+=" $(ip neigh show)"
        ip=$(ip neigh show | awk  '/lladdr/ {print $1, $5}' | sort -u | awk '{print $1}' | sort | uniq -d)
        if [[ -z $ip ]]; then
                echo "MAC check passed"
        else
                echo "MAC addresses collision!"
        fi

        if output_2+=" $(ping 8.8.8.8 -c 4 2>&1)"; then
                echo "internet is reachable"
        else
                echo "internet is unreachable"
        fi

        output_3+=" $(ip r 2>&1)"

        if grep -q "default" <<< "$output_3" ; then
                echo "default ip route exist"
        else
                echo "default ip route doesn't exist"
        fi

        if output_4+=" $(curl -I --max-time 5 https://ya.ru 2>&1)" ; then
                echo "HTTPS connection is reachable"
        else
                echo "HTTPS connection is unreachable"
        fi

        output_5+=" $PRETTY_NAME"$'\n'"$(ip addr show | grep -E 'link/ether|inet ')"
}
commands

output="$output_5 $output_1 $output_2 $output_3 $output_4"

if [[ -z $file ]]; then
        echo "done."
        exit 0
fi

if [[ ! -e $file ]]; then
        echo "$output" > "$file"
else
        echo "error in log writing"
fi

if [[ -z $verbose ]]; then
        exit 0
elif [[ "$verbose" == "-o" ]] ; then
        echo '
╔═╗╔═╗╔╦╗╔╦╗╔═╗╔╗╔╔╦╗  ╔═╗╦ ╦╔╦╗╔═╗╦ ╦╔╦╗
║  ║ ║║║║║║║╠═╣║║║ ║║  ║ ║║ ║ ║ ╠═╝║ ║ ║
╚═╝╚═╝╩ ╩╩ ╩╩ ╩╝╚╝═╩╝  ╚═╝╚═╝ ╩ ╩  ╚═╝ ╩
'
        echo "$output"
else
        echo "unknown options!"
        echo "usage: vmdia_net_isolation <log_file> [-o]"
        echo "options:"
        echo "-o   show command output"
        exit 2
fi
