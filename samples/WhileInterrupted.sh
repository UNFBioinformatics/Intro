#!/bin/bash

# Store the number of lines that the user wants the script to print. 
n=$1

# Start the line counter at 1. 
i=1

# Read the input poem 
while read -r line
do

#Check if the line is equal, less, or more than the number. 
if [ $i -le $n ]
then

#Show the line of the poem 
echo "$line" 

#Wait one second before going to the next line 
sleep 1 

#Increasing the line counter by one 
((i++))

# Handle the case when the requested number of lines has been printed.
else 

#Stop the loop when the poem lime has been shown on the screen
break

# End the conditional statement.
fi 

#Finish the while loop
done

#Show a message to the user on who edited the script
echo "The script was made by Alexandra Ramirez." 
