#!/bin/bash

echo "Scripting is fun!"
MY_NAME="jane"
MY_ACTIVITY="sing"
echo "I like my name $MY_NAME"
echo "I am $MY_ACTIVITYing . this is without {}"
echo echo "I am ${MY_ACTIVITY}ing . this is with {}"

SERVER_NAME=$(hostname)
echo "The hostname is: $SERVER_NAME"

NUMS_2="910"
echo "Last two numbers: $NUMS_2"
