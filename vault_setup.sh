#!/bin/bash

#Variables initialization

#making files and dir
mkdir -p secure_vault # Creates the 'secure_vault' dir
touch secure_vault/{keys.txt,secrets.txt,logs.txt} # Creates the files 'keys.txt', 'secrets.txt', 'logs.txt'

# Welcome msgs using I/O redirection
echo "# Welcome to Keys" > secure_vault/keys.txt 
echo "# Beware the Secrets below" > secure_vault/secrets.txt
echo "# Logs: " > secure_vault/logs.txt 

echo "Vault Succesfully Setup" # Succsess message
ls -l

