#!/bin/bash

#Function Design - this function simple changes the permissions of the file
updatePermission(){
	local file=$1
	local perm=$2

	chmod $perm secure_vault/"$file.txt"
}


# Check if file exists
if [ -d secure_vault ]; then
	echo -e "File Exists\n"
else
	echo "File Doesn't Exist"
	exit
fi

echo "Current Permissions:"
ls -l secure_vault/{keys.txt,secrets.txt,logs.txt}

read -p "Assign new permissions?[(Y)es/(N)o]" usrChoice

if [[ $usrChoice == "y" ]] then
	
	echo -e "\n1) keys.txt\n2) secrets.txt\n3) logs.txt\n"

	read -p "What file?(Name) " changingFile 

	read -p "What Permission do you wish to give it? " newFilePermission
	
	updatePermission "$changingFile" "$newFilePermission"

	echo -e "New File Permissions:"
	ls -l secure_vault/{keys.txt,secrets.txt,logs.txt}

elif [[ $usrChoice == "" ]] then
	chmod 600 secure_vault/keys.txt
	chmod 640 secure_vault/secrets.txt
	chmod 644 secure_vault/logs.txt
	ls -l secure_vault/{keys.txt,secrets.txt,logs.txt}
	exit
elif [[ $usrChoice == "n" ]] then
	exit
fi
