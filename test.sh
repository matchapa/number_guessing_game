#!/bin/bash
# This is a test file for .sh

NUMBER=45

echo "The number is: $NUMBER"

(( NUMBER++ ))

echo "new number: $NUMBER"

NEW_NUMBER=12
NUMBER=$NEW_NUMBER

echo "new new number: $NUMBER"