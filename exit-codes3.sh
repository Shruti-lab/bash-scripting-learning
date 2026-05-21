#! /bin/bash

HOST="googla.com"
ping -c 1 "$HOST"

if [ $? -ne "0" ]
then 
	echo "Host unreachable........................................."
	exit 1
fi
	echo "Host reachable///////////////////////////////////////////////////////////////////......................."
	exit 0



# Once the script encounters exit <code> command/statement the execution stops. The exit code of ENTIRE script is the exit code of last executed statement in it.
# ping -c 1 "domai"   ===>> Here -c -> means count 1 -> means number of packets sent so  "-c 1" -> means count of 1 packet is sent
