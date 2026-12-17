#!/bin/bash

echo "=================================="
echo "          Tool-Trunk              "
echo " Created By: FARMAN ALI           "
echo " Roll No:    22BSCYS0017          "
echo "=================================="
echo ""
echo "Example: muet.edu.pk"
read -p "Enter URL: " target

if [ -z "$target" ]; then
    echo "Error: Target URL cannot be empty."
    exit 1
fi

echo ""
echo "Tool List"
echo "1 Nmap"
echo "2 Subdomain (Sublist3r)"
echo "3 Nikto"
echo "4 Waf00f"
echo "5 Sqlmap"
echo ""
read -p "Enter: " choice

case $choice in
    1)
        echo "[*] Running Nmap on $target..."
        nmap "$target"
        ;;
    2)
        echo "[*] Running Sublist3r on $target..."
        sublist3r -d "$target"
        ;;
    3)
        echo "[*] Running Nikto on $target..."
        nikto -h "$target"
        ;;
    4)
        echo "[*] Running Wafw00f on $target..."
        wafw00f "https://$target"
        ;;
    5)
        echo "[*] Running Sqlmap on $target..."
        sqlmap -u "http://$target" --batch
        ;;
    *)
        echo "Invalid option. Please choose a number between 1 and 5."
        exit 1
        ;;
esac
