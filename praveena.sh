#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -p "Enter website name: " website

if [[ ! "$website" =~ ^https?:// ]]; then
    website="https://$website"
fi

echo "Checking website..."

result=$(curl -L -o /dev/null -s -w "%{http_code} %{time_total}" \
    --connect-timeout 10 "$website")

if [ $? -eq 0 ]; then

    code=$(echo "$result" | awk '{print $1}')
    time=$(echo "$result" | awk '{print $2}')

    echo "Website Status: ONLINE"
    echo "HTTP Response Code: $code"
    echo "Response Time: $time seconds"

else
    echo "Website Status: OFFLINE or unreachable"
fi
