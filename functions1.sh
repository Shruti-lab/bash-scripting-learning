#! /bin/bash

function hello(){

	echo "Hello World! How are you doing?"
	now
}
#hello
function now(){
	echo "It's $(date +%r)"
}

hello


# We can pass arguments to function. $1 correcponds to first argument, $2 to second and so on.. BUT $0 still corresponds to script name NOT function name


function hello2(){

echo "Hello $1! How are you doing man!"
}

hello2 Json


function multiple_hello(){
GLOBAL_VAR=90
for NAME in $@
do
	echo "Multiple hello to $NAME!........................."
done

local LOCAL_VAR=4234233
echo "LOCAL_VAR="$LOCAL_VAR
}

#Before calling function: GLOBAL_VAR IS NOT AVAILABLE YET as the function is not yet called
echo "GLOBAL_VAR:"$GLOBAL_VAR
multiple_hello Arya Rodrigue Viva

#After calling function: GLOBAL_VAR is available now which was defined in the function.
echo "GLOBAL_VAR:"$GLOBAL_VAR 
echo LOCAL_VAR which was defined in the function=$LOCAL_VAR

# Functions can accept parameters. The first parameter is stored in $1. The second parameter is stored in $2. etc
# $@ contains all of the parameters. Just like the shell script $0 = the script itself not the function name.
# By default the variables are global scope. Variables have to be defined before used.
# Local variables can only be accessed within the fucntion it is declared. Create using the local keyword. Only functions can have local variables.
