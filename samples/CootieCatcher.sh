#!/bin/bash

# Set the starting score to zero.
score=0

# Display the game title.
echo "COOTIE CATCHER GAME"

# Tell the player how many questions they will answer.
echo "Answer the five questions below."

# Tell the player how many correct answers are needed to win.
echo "You need 4 out of 5 correct to win!"

# Display question 1.
echo "1. Which animal has stripes?"

# Dispay answer option a. 
echo "A. Zebra"

# Display answer choice B.
echo "B. Lion"

# Display answer choice C.
echo "C. Penguin"

# Display answer choice D.
echo "D. Giraffe"

# Ask the player for their answer.
read -p "Enter your answer: " answer

# Check whether the players answer is A or a. 
if [ "$answer" = "A" ] || [ "$answer" = "a" ]; then

#Tell the player their answer is correct 
echo "Correct!" 

# Add one point.
((score++))

# If the answer is incorrect.
else

# Display the correct answer.
echo "Incorrect! The correct answer is Zebra."

# End the if statement.
fi

# Print a blank line.
echo ""

# Display question 3.
echo "3. Which is a primary color?"

# Display answer choices.
echo "A. Purple"
echo "B. Green"
echo "C. Blue"
echo "D. Silver"

# Ask the player for their answer.
read -p "Enter your answer: " answer

# Check whether the answer is A or a.
if [ "$answer" = "C" ] || [ "$answer" = "c" ]; then

# Tell the player their answer is correct.
echo "Correct!"

# Add one point.
((score++))

# If the answer is incorrect.
else

# Display the correct answer.
echo "Incorrect! The correct answer is Blue."

# End the if statement.
fi

# Print a blank line.
echo ""

# Display question 3.
echo "3. What is the chemical symbol for Gold?"

# Display answer choices.
echo "A. Au"
echo "B. Ga"
echo "C. Ag"
echo "D. O"

# Ask the player for their answer.
read -p "Enter your answer: " answer

# Check whether the answer is A or a.
if [ "$answer" = "A" ] || [ "$answer" = "a" ]; then

# Tell the player their answer is correct.
echo "Correct!"

# Add one point.
((score++))

# If the answer is incorrect.
else

# Display the correct answer.
echo "Incorrect! The correct answer is Au."

# End the if statement.
fi

# Print a blank line.
echo ""

# Display question 4.
echo "4. What year was the Declaration of Independence signed?"

# Display answer choices.
echo "A. 1942"
echo "B. 1776"
echo "C. 2024"
echo "D. 99 BC"

# Ask the player for their answer.
read -p "Enter your answer: " answer

# Check whether the answer is B or b.
if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then

# Tell the player their answer is correct.
echo "Correct!"

# Add one point.
((score++))

# If the answer is incorrect.
else

# Display the correct answer.
echo "Incorrect! The correct answer is 1776."

# End the if statement.
fi

# Print a blank line.
echo ""

# Display question 5.
echo "5. Which state is NOT landlocked?"

# Display answer choices.
echo "A. Ohio"
echo "B. Florida"
echo "C. Illinois"
echo "D. Utah"

# Ask the player for their answer.
read -p "Enter your answer: " answer

# Check whether the answer is B or b.
if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then

# Tell the player their answer is correct.
echo "Correct!"

# Add one point.
((score++))

# If the answer is incorrect.
else

# Display the correct answer.
echo "Incorrect! The correct answer is Florida."

# End the if statement.
fi

# Print a blank line.
echo ""

# Display the final score heading.
echo "FINAL SCORE"

# Display the player's score.
echo "You got $score out of 5 correct."

# Check whether the player got at least 4 correct.
if [ "$score" -ge 4 ]; then

# Tell the player they won.
echo "YOU WIN!"

# Display the good luck message.
echo "The Cootie Catcher predicts good luck!"

# If the player got fewer than 4 correct.
else

# Tell the player they lost.
echo "YOU LOSE!"

# Display the bad luck message.
echo "The Cootie Catcher predicts bad luck!"

# End the final if statement.
fi