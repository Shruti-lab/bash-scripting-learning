#! /bin/bash
# Note:- functions in a shell script must be defined prior to their use.!!!!
# Valid exit codes range from 0 to 255. 0=Success. to get the exit status: $?

function my_function(){
echo "my_function() executed!!!!"

}

echo  exit status=$?

function backup_file () {
# first check if it a file and it does exist
	if [ -f $1 ]
	then
# $$ => this refers t PID of the process, so everytime we run the script the PID will be different. 
	BACK="/home/shruti/Documents/Learning/Shell-scripting/backup/tmp/$(basename ${1}).$(date +%F).$$"
	echo "Backing up $1 to ${BACK}"
	cp $1 $BACK
	fi
# return 1 -> now the $? ie exit status variable after this function refers to the exit status of function executed, if  it executed successfully or not, 
# NOT THE  "cp" command.So inorder to check for the exit status of cp command whether the backup was complete refer to the next fucntion.
}

backup_file /home/shruti/Documents/Learning/Shell-scripting/backup/hello.txt
if [ $? -eq 0 ]
then 
	echo "Backup succeeded!"
fi


function 
