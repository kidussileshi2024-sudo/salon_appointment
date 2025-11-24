#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"
echo -e "\n~~~~~ Hair Salon ~~~~~\n"
echo -e "\nWELCOME TO OUR SALON\n"
MENU(){
  if [[ $1 ]]
then
  echo -e "\n$1"
fi
 echo -e "\nThis are our list of services"
 #echo -e "\n1) Haircuts\n2) Hair Coloring\n3) Treatments\n4) EXIT"
 SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")

  echo "$SERVICES" | while read SERVICE_ID BAR NAME
  do
    echo "$SERVICE_ID) $NAME"
  done

 read SERVICE_ID_SELECTED
 case $SERVICE_ID_SELECTED in 
 1) HAIRCUTS ;;
 2) HAIR_COLOR ;;
 3) TREATMENT ;;
 4) EXIT ;;
 *) MENU "Please choose a valid option";;
 esac

}

HAIRCUTS(){
  echo -e "\nYOUR PHONE NUMBER?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_ID ]]
  then 
  echo -e "\nPlease enter your name "
  read CUSTOMER_NAME
  INSERT_CUSTOMER_NAME_R=$($PSQL "INSERT INTO customers(name,phone) values('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
  fi
  echo -e "\nWhat time would u like to come?"
  read SERVICE_TIME
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

  CUSTOMER_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES('$CUSTOMER_ID','$SERVICE_ID_SELECTED','$SERVICE_TIME')")
  CUSTOMER_INFO=$($PSQL "SELECT s.name AS serv , time , c.name AS cus FROM customers c INNER JOIN appointments USING(customer_id) INNER JOIN services s USING(service_id) WHERE customer_id=$CUSTOMER_ID")
  echo "I have put you down for a $(echo "$CUSTOMER_INFO" | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); gsub(/^[ \t]+|[ \t]+$/, "", $3); print $1 " at " $2 ", " $3}')."
}
HAIR_COLOR(){
echo -e "\nYOUR PHONE NUMBER?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_ID ]]
  then 
  echo -e "\nPlease enter your name "
  read CUSTOMER_NAME
  INSERT_CUSTOMER_NAME_R=$($PSQL "INSERT INTO customers(name,phone) values('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
  fi
  echo -e "\nWhat time would u like to come?"
  read SERVICE_TIME
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

  CUSTOMER_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES('$CUSTOMER_ID','$SERVICE_ID_SELECTED','$SERVICE_TIME')")
  CUSTOMER_INFO=$($PSQL "SELECT s.name AS serv , time , c.name AS cus FROM customers c INNER JOIN appointments USING(customer_id) INNER JOIN services s USING(service_id) WHERE customer_id=$CUSTOMER_ID")
  echo "I have put you down for a $(echo "$CUSTOMER_INFO" | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); gsub(/^[ \t]+|[ \t]+$/, "", $3); print $1 " at " $2 ", " $3}')."
}
TREATMENT(){

echo -e "\nYOUR PHONE NUMBER?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_ID ]]
  then 
  echo -e "\nPlease enter your name "
  read CUSTOMER_NAME
  INSERT_CUSTOMER_NAME_R=$($PSQL "INSERT INTO customers(name,phone) values('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
  fi
  echo -e "\nWhat time would u like to come?"
  read SERVICE_TIME
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

  CUSTOMER_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES('$CUSTOMER_ID','$SERVICE_ID_SELECTED','$SERVICE_TIME')")
  CUSTOMER_INFO=$($PSQL "SELECT s.name AS serv , time , c.name AS cus FROM customers c INNER JOIN appointments USING(customer_id) INNER JOIN services s USING(service_id) WHERE customer_id=$CUSTOMER_ID")
  echo "I have put you down for a $(echo "$CUSTOMER_INFO" | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); gsub(/^[ \t]+|[ \t]+$/, "", $3); print $1 " at " $2 ", " $3}')."
}
SPO(){

echo -e "\nYOUR PHONE NUMBER?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_ID ]]
  then 
  echo -e "\nPlease enter your name "
  read CUSTOMER_NAME
  INSERT_CUSTOMER_NAME_R=$($PSQL "INSERT INTO customers(name,phone) values('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
  fi
  echo -e "\nWhat time would u like to come?"
  read SERVICE_TIME
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

  CUSTOMER_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES('$CUSTOMER_ID','$SERVICE_ID_SELECTED','$SERVICE_TIME')")
  CUSTOMER_INFO=$($PSQL "SELECT s.name AS serv , time , c.name AS cus FROM customers c INNER JOIN appointments USING(customer_id) INNER JOIN services s USING(service_id) WHERE customer_id=$CUSTOMER_ID")
  echo "I have put you down for a $(echo "$CUSTOMER_INFO" | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $2); gsub(/^[ \t]+|[ \t]+$/, "", $3); print $1 " at " $2 ", " $3}')."
}
EXIT(){
  echo -e "\n THANK YOU FOR COMING!"
}
MENU
