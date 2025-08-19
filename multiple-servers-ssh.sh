#!/bin/bash

# Prompt for IP addresses
echo "Enter the IP addresses separated by space (e.g. XXX.XX.XXX.XXX1 XXX.XX.XXX.XXX2 ...):"
read -a ips  # Read IP addresses into an array

# Prompt for the command/string to grep
echo "Enter the command to run or the string to grep (e.g. 'grep -a \"XXXXX\"'):"
read grep_command  # Read the command or string to grep

# Activate the terminal window
xdotool search --sync --onlyvisible --class terminator windowactivate --sync %@

# Loop through each IP and execute the commands
for (( i=0; i<${#ips[@]}; i++ )); do
    if [ $i -eq 0 ]; then
        # For the first IP, open a new tab
        echo "0";
	xdotool key ctrl+shift+t
    elif [ $i -eq 1 ]; then
        # For the second IP, split horizontally
        echo "1";
	xdotool key ctrl+shift+o
    elif [ $i -eq 2 ]; then
        # For the third IP, split vertically
        xdotool key ctrl+shift+e
    elif [ $i -eq 3 ]; then
        # For the fourth IP, switch tabs and split vertically
        xdotool key ctrl+Tab
        xdotool key ctrl+shift+e
    elif [ $i -eq 4 ]; then
        # For the fifth IP, switch tabs and split vertically
        xdotool key ctrl+Tab
        xdotool key ctrl+shift+e
    elif [ $i -eq 5 ]; then
        # For the sixth IP, switch tabs and split vertically
        xdotool key ctrl+Tab
        xdotool key ctrl+shift+e
    fi

    sleep 1  # Small delay to allow the terminal to adjust
    xdotool type "sshpass -p XXXX ssh ${ips[$i]}"
    xdotool key Return
    sleep 1
    xdotool type "$grep_command"
    xdotool key Return
    sleep 0.5
done

