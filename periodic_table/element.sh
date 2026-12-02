#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

if [[ -z $1 ]]
then
	echo Please provide an element as an argument.
else
	# check if input is a number
	if [[ $1 =~ ^[0-9]+$ ]]
	then
		# search DB for element with the corresponding number
		NUM_QUERY=$($PSQL "SELECT * FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id WHERE elements.atomic_number = $1")

		# if not in db
		if [[ -z $NUM_QUERY ]]
		then
			echo I could not find that element in the database.
		else

			# display info
			echo $NUM_QUERY | while read NUMBER BAR SYMBOL BAR NAME BAR NUMBER BAR MASS BAR MELT BAR BOIL BAR TYPE_ID BAR TYPE_ID BAR TYPE
			do
				echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
			done
		fi
	fi

	# check if input matches symbol syntax
	if [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
	then

		# search DB for element with the corresponding symbol
		SYM_QUERY=$($PSQL "SELECT * FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id WHERE elements.symbol = '$1'")
		
		# if not in DB
		if [[ -z $SYM_QUERY ]]
		then
			echo I could not find that element in the database.
		else

			# display info
			echo $SYM_QUERY | while read NUMBER BAR SYMBOL BAR NAME BAR NUMBER BAR MASS BAR MELT BAR BOIL BAR TYPE_ID BAR TYPE_ID BAR TYPE
			do
				echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
			done
		fi
	fi

	# check if input is the name
	if [[ $1 =~ ^[A-Za-z]{3,} ]]
	then
		# search db by name
		NAME_QUERY=$($PSQL "SELECT * FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id WHERE elements.name = '$1'")

		# if not in db
		if [[ -z $NAME_QUERY ]]
		then
			echo I could not find that element in the database.
		else
			# display info
			echo $NAME_QUERY | while read NUMBER BAR SYMBOL BAR NAME BAR NUMBER BAR MASS BAR MELT BAR BOIL BAR TYPE_ID BAR TYPE_ID BAR TYPE
			do
				echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
			done
		fi
	fi
fi
