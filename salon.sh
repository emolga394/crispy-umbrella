#! /bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"


MAIN_MENU(){
if [[ $1 ]]
then
  echo -e "\n$1"
fi
GET_SERVICES=$($PSQL "SELECT service_id,name FROM services ORDER BY service_id")
echo "$GET_SERVICES" | while read SERVICE_ID BAR SERVICE_NAME
do
  echo "$SERVICE_ID) $SERVICE_NAME"
done
  read SERVICE_ID_SELECTED
  case $SERVICE_ID_SELECTED in
    1) CHECK_CUSTOMER ;;
    2) CHECK_CUSTOMER ;;
    3) CHECK_CUSTOMER ;;
    *) MAIN_MENU "Please enter a valid option.";;
  esac

}

CHECK_CUSTOMER(){
  echo -e "\n Please enter your phone number:"
  read CUSTOMER_PHONE
  CHECK_PHONE=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CHECK_PHONE ]]
  then
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    ADD_CUSTOMER_NAME=$($PSQL "INSERT INTO customers(phone,name) VALUES('$CUSTOMER_PHONE','$CUSTOMER_NAME')")
  else
    CUSTOMER_NAME=$CHECK_PHONE
  fi
CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
CUSTOMER_SERVICE=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
echo -e "\nWhat time would you like your$CUSTOMER_SERVICE, $CUSTOMER_NAME?"
read SERVICE_TIME

ADD_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES($CUSTOMER_ID,$SERVICE_ID_SELECTED,'$SERVICE_TIME')")
echo -e "\nI have put you down for a $CUSTOMER_SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."
}



MAIN_MENU