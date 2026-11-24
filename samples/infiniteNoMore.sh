#!/bin/bash

# Initialize the loop counter
i=0

# Initialize the hand variable
hand=0

# Continue the loop until gets to 6 and stops. 
while [ $hand -ne 6 ]

# Start the loop. 
do 

# Generate a random number between 1 and 10
hand=$((( RANDOM % 10)+1))

# Show the random number that was generated 
echo $hand 

# Increase the loop counter 
((i++))

# Checking to see if the loop counter has reached 10. 
if [ $i -eq 10 ]

# In case the value is true. 
then 

# Make the loop when it reaches at 6. 
hand=6 

# End the "if" statement after checking if the loop has reached 10 times. 
fi 

#Wait a small amount of time (0.1 seconds) to start running the next loop again.
sleep 0.1

# End this loop condition and go back to check the while condition
done 



