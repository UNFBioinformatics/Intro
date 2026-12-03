#!/bin/bash
#Set the maximum number of input lines to print
max_lines=10
#Initialize the number of lines printed
count=0
#Read lines from standard input until the limit is reached or input ends
while [ "$count" -lt "$max_lines" ] && read -r line
do
    #Print the current input line
    printf '%s\n' "$line"
    #Increase the number of lines printed by one
    ((count++))
    #Pause for one second after printing each line
    sleep 1
done
#Print the script creator's name after the loop finishes
echo "This script was made by Rhiannon."
# Run from the workspace root: bash samples/WhileInterrupted.sh 10 <Inputfiles/While.txt




