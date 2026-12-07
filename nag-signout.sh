#!/bin/bash

choice="$(echo -e 'cancel\n1 suspend\n2 logout\n3 reboot\n4 shutdown' | dmenu -i -p 'power_')"

case "$choice" in
    "1 suspend")
        systemctl suspend;;
    "2 logout")
        i3-msg exit;;
    "3 reboot")
        systemctl reboot;;
    "4 shutdown")
        systemctl poweroff;;
esac

