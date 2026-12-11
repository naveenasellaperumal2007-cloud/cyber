#!/bin/bash

echo "===== VPN MANAGER ====="

echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "4. Exit"

read -p "Enter your choice: " choice

case $choice in

1)
    read -p "Enter VPN config file path (.ovpn): " config

    if [ -f "$config" ]; then
        sudo openvpn --config "$config" --daemon

        echo "VPN connection started!"
    else
        echo "VPN configuration file not found!"
    fi
    ;;

2)
    sudo pkill -x openvpn

    echo "VPN disconnected (if an OpenVPN process was running)."
    ;;

3)
    echo "===== YOUR PUBLIC IP ====="

    curl -s --max-time 10 https://api.ipify.org

    echo
    ;;

4)
    echo "Exiting VPN Manager."
    exit 0
    ;;

*)
    echo "Invalid choice!"
    ;;

esac
