#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"

echo "Select one of the services below:"
SERVICES=$($PSQL "SELECT service_id,name from services order by service_id")
echo "$SERVICES" | while IFS="|" read SERVICE_ID NAME
do
  echo "$SERVICE_ID) $NAME"
done

#prompt users to enter service id
read SERVICE_ID_SELECTED
SERVICE_NAME=$($PSQL"select name from services where service_id=$SERVICE_ID_SELECTED")
#loop if not one of the options
while [[ -z $SERVICE_NAME ]]
do
  echo "Please enter one of the numbers that are listed:"
  SERVICES=$($PSQL "SELECT service_id,name from services order by service_id")
  echo "$SERVICES" | while IFS="|" read SERVICE_ID NAME
  do
  echo "$SERVICE_ID) $NAME"
  done
  read SERVICE_ID_SELECTED
  SERVICE_NAME=$($PSQL"select name from services where service_id=$SERVICE_ID_SELECTED")
done



#enter phone number
echo "Please enter your phone number:"
read CUSTOMER_PHONE
#check if phone number in customer id
CUSTOMER_NAME=$($PSQL"select name from customers where phone='$CUSTOMER_PHONE'")
#loop if not one of the options
while [[ -z $CUSTOMER_NAME ]]
do
  #if not ask for name
  echo "Please enter your name:"
  read CUSTOMER_NAME
  $PSQL "insert into customers(phone, name) values('$CUSTOMER_PHONE', '$CUSTOMER_NAME')"
done

#ask for time
echo "Enter the time of your appointment:"
read SERVICE_TIME
$PSQL "insert into appointments(time) values ('$SERVICE_TIME')"

#appointment message.
echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
