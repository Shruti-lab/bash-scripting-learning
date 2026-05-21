#! /bin/bash
# && -> AND, Note: if cmd1 && cmd2 ==>> cmd2 will execute only if cmd1 is successfull ie exit status code is 0
# For example:- mkdir /tmp/bak && cp test.txt /tmp/bak  => Here the 2nd command cp will run only if first command mkdir is successfully run

# || -> OR, Note: if cmd1 || cmd2  ==>> cmd2 will execute only if first cmd1 before || FAILS. If cmd1 succeeds then cmd2 is NOT RUN
# For example cp test.txt /tmp/bak || cp test.txt /tmp ==>> Here 2nd  command to copy (cp)  test.txt into /tmp runs only if copying into /tmp/bak fails (command before ||)

HOST="google.com"
ping -c 1 $HOST || echo "$HOST unreachable"

ping -c 1 $HOST && echo "$HOST reachable"

# The semicolon: seperate commands with semicolon to make sure all commands get executed. So if previous commands (commands before ';' fail) still the commands after ';' will execute.
cp test.txt /tmp/bak ; ls -l
# Above commands are same as both commands on seperate lines:-
# cp test.txt /tmp/bak
# ls -l


echo "=======================================================================Another example of using ';' ================================================================"
echo ""
ls -lt ; hostname ; uptime
