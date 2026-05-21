#! /bin/bash

HOST="googla.com"
ping -c 1 $HOST
if [ "$?" -eq "0" ]
then 
echo "Host $HOST is reachable...."
else
echo "Host $HOST is not reachable $? ....."
echo $?
fi
echo $?


echo "Now 2nd try.."
ping -c 1 "google.com"
RETURN_CODE=$?
if [ $RETURN_CODE -eq "0" ]
then 
echo "Host HOST is reachable...."
else
echo "Host HOST is not reachable $? ....."
fi

