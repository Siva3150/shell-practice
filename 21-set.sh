#!/bin/bash 

set -e 

error() {
    echo "There is ian error in $LINENO, Command is: $BASH_COMMAND"
}

trap "Error" ERR

echo "Hello.."
echo "Before error.."
ccaffjl;dnf # here shell understands there is an error and signal is ERR
echo "After error"