#!/bin/bash 

echo "All variables passed to the script: $@"
echo "All variables passed to the script: $*" 
echo "Script name: $0"
echo "Current Directory: $PWD" 
echo "who is running this: $USER" 
echo "Home Directory of user: $HOME" 
echo "PID of the script: $$"
sleep 50 & 
echo "PID of the last command in background is: $!" 
echo "PID of the last command is: $?"