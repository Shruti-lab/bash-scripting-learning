#! /bin/bash

echo "This scipt is for reading postional parameters and operating on them..."

echo "{dollar}0 is script file name: $0"
echo "{dollar}1 is 1st param after script file  name: $1"
echo "{dollar}1 is 2nd param after script file  name: $2"
echo "{dollar}1 is 3rd param after script file  name: $3"
echo "{dollar}1 is 4th param after script file  name: $4"


echo "I can also iterate through other params and access them via '$@'"

for USER in $@
do
	echo "Param: $USER"
done


