#!/bin/bash  

USERID=$(id -u)
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

LOGS_FOLDER="/var/log/shellscript"
SCRIPT_NAME=$( echo $0 | cut -d "." -f1 )
LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log" #/var/log/shellscript/18-logs.log 

mkdir -p $LOGS_FOLDER
echo "Script started excuted at: $(date)" |  tee -a $LOG_FILE

if [ $USERID -ne 0 ]; then 
  echo "ERROR: please run this script with root access" 
  exit 1 # failure is other than 0
fi 

VALIDATE(){ # functions receive inputs through args just like shell script args

if [ $1 -ne 0 ]; then 
  echo -e "installing $2 is $R failure $N" | tee -a $LOG_FILE
  exit 1 # failure is other than 0
else 
  echo -e "installing $2 is $G success $N" | tee -a $LOG_FILE
fi 

}

#$@ -- all packages names

for package in $@ 
do 

  #check package is already installed or not.
  dnf installed installed $package &>>$LOG_FILE

  # if exit status is o means package already installed, if not means package needs to install.
  if [ $? -ne 0 ]; then 
   dnf install $package -y &>>$LOG_FILE
   VALIDATE $? "$PACKAGE" 
  else 
   echo -e "$package already installed ... $Y Skipping $N"
  fi 
done 