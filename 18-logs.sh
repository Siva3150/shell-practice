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

dnf list installed mysql &>>$LOG_FILE
  if [ $? -ne 0 ]; then 
   dnf install mysql -y &>>$LOG_FILE
   VALIDATE $? "MYSQL" 
  else 
   echo -e "Mysql already installed $Y Skipping $N" | tee -a $LOG_FILE
fi



dnf list installed nginx &>>$LOG_FILE
 if [ $? -ne 0 ]; then 
   dnf install nginx -y &>>$LOG_FILE
   VALIDATE $? "Nginx"
 else 
   echo -e "Nginx already installed $Y Skipping $N" | tee -a $LOG_FILE
 fi 

dnf list installed python3 &>>$LOG_FILE
 if [ $? -ne 0 ]; then 
  dnf install python3 -y &>>$LOG_FILE
  VALIDATE $? "Python3"
 else 
  echo -e "Python3 already installed $Y skipping $N" | tee -a $LOG_FILE
fi 
