#!/bin/bash

echo "===== PASSWORD GENERATOR ====="

read -p "Enter password length: " length

if ! [[ "$length" =~ ^[0-9]+$ ]] || (( length < 8 || length > 128 )); then
    echo "Enter a length between 8 and 128."
    exit 1
fi

chars='A-Za-z0-9!@#$%^&*()_+-='

password=""

while [ ${#password} -lt "$length" ]
do
    password+=$(openssl rand -base64 48 | tr -dc "$chars")
done

password=${password:0:length}

echo "Generated Password: $password"
