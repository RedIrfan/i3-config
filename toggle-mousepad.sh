#!/bin/bash

STATUS=$(xinput list-props 9 | grep "Device Enabled" | awk '{print $NF}')

echo $STATUS
if [ $STATUS -eq 1 ]; then
    xinput disable 9
else
    xinput enable 9
fi
