#!/bin/bash 

USERID=$(id -u)

if [ $USERID -ne 0 ]; then 
  echo "ERROR: please run this script with root access" 
  exit 1 # failure is other than 0
fi 

dnf install mysql -y 

if [ $? -ne 0 ]; then 
  echo "EEROR: installing mysql is failure" 
  exit 1 # failure is other than 0
else 
  echo "installing mysql is success"
fi 

