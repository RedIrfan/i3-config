#!/bin/bash

valuefile="/home/johnlaptop/.config/i3/toggle-polybar.var"

if [ ! -f "$valuefile" ]; then
    mode="0"
else
    mode=$(cat "$valuefile")
fi

if [ "$mode" == "0" ] || [ "$1" = "-s" ]; then
    killall -q polybar
    polybar &
    mode="1"
else
    killall -q polybar
    mode="0"
fi

echo "${mode}" > "${valuefile}"
