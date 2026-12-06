#!/bin/bash 

#!/bin/bash 

USERID=$(id -u)
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

if [ $USERID -ne 0 ]; then 
  echo "ERROR: please run this script with root access" 
  exit 1 # failure is other than 0
fi 

VALIDATE(){ # functions receive inputs through args just like shell script args

if [ $1 -ne 0 ]; then 
  echo -e "installing $2 is $R failure $N" 
  exit 1 # failure is other than 0
else 
  echo -e "installing $2 is $G success $N"
fi 

}

dnf list installed mysql 
  if [ $? -ne 0 ]; then 
   dnf install mysql -y 
   VALIDATE $? "MYSQL" 
  else 
   echo -e "Mysql already installed $Y Skipping $N"
fi



dnf list installed nginx 
 if [ $? -ne 0 ]; then 
   dnf install nginx -y 
   VALIDATE $? "Nginx"
 else 
   echo -e "Nginx already installed $Y Skipping $N"
 fi 

dnf list installed python-3
 if [ $? -ne 0 ]; then 
  dnf install python3 -y 
  VALIDATE $? "Python3"
 else 
  echo -e "Python-3 already installed $Y skipping $N" 
fi 
