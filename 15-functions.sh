#!/bin/bash 

USERID=$(id -u)

if [ $USERID -ne 0 ]; then 
  echo "ERROR: please run this script with root access" 
  exit 1 # failure is other than 0
fi 

VALIDATE(){ # functions receive inputs through args just like shell script args

if [ $1 -ne 0 ]; then 
  echo "ERROR: installing $2 is failure" 
  exit 1 # failure is other than 0
else 
  echo "installing $2 is success"
fi 

}

dnf install mysql -y 

VALIDATE() $? "MYSQL" 


dnf install nginx -y 

VALIDATE() $? "Nginx"

dnf install python3 -y 
 
VALIDATE() $? "Python3"
