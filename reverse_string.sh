#! /bin/bash

# Example 1: Simple string
input_string="Hello World"
rev <<< "$input_string"
# Output: dlroW olleH

# Example 2: Reversing a number
input_string="12345"
rev <<< "$input_string"
# Output: 54321

# Even this works - piping
echo "hello worlds" | rev
