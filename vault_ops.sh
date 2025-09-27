#!/bin/bash

while true 
do 
	echo -e "\n\n**********************\n1. Add Secret\n2. Update Secret\n3. Add Log Entry\n4. Access Keys\n5. Exit\n**********************"
	read -p "Enter Selection: " usrMenuSelect # Users menu selectioni
	
	case $usrMenuSelect in 
		[1])
			read -p "What's the secret: " newSecret
			
			if grep -Fxq "$newSecret" secure_vault/secrets.txt; then
				echo -e "\n**********************\nSecret already Exists!\n**********************\n\n\n"
				sleep '.3'
				continue
			else
				echo $newSecret >> secure_vault/secrets.txt
				echo -e "\n**********************\nSecret Added\n**********************\n\n\n"
				sleep '.3'
				continue
			fi
		;;
		[2])
			read -p "What secret do you wish to replace: " usrSecretSelection
		
			if grep -Fxq "$usrSecretSelection" secure_vault/secrets.txt ; then
			       read -p "What do you wanna change it to: " updatedSecret
		       		sed -i "s/$usrSecretSelection/$updatedSecret/" secure_vault/secrets.txt
				echo -e "\n**********************\nSecret Changed\n**********************\n\n\n"	
		 		sleep '.3'
				continue
			else
				echo -e "\n**********************\nNo Match Found.\n**********************\n\n\n"
				sleep '.3'
				continue	
			fi
		;;
		[3]) 
			echo -e "**********************"
			read -p "Enter log: " usrEntry
			echo -e "\n**********************\n$usrEntry \nWritten on: $(date) \n**********************"  >> secure_vault/logs.txt 	
			echo -e "\n"
			cat secure_vault/logs.txt
			echo -e "\n**********************\nLog Updated!\n**********************\n\n\n"
		;;
		[4])
			echo -e "\n**********************\nAccess Denied\n**********************\n\n\n" 
			sleep '.3'
			continue
		;;
		[5])
			exit
		;;
	esac
	sleep 1
done	
