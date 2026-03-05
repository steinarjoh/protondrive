#!/bin/bash

# This script connects to proton Drive from Linux.
# The input is the 2FA cone from your security app.
# This script reqires Proton Drive account, 
# rclone installed on the linux distro and that the Proton account have 2FA security enabled

echo "Remember to log in to Proton Drive at your Browser first!"
read -p "Did you do that? Yes(y) / No(n):- " choice
if [ "$choice" = "y" ]; then
echo "please enter the 2FA code"
read code
echo "code is ${code}, is this correct?"
read -p "Enter your choice. Yes(y) / No(n):- " choice
if [ "$choice" = "y" ]; then 
echo "rclone mount proton: ProtonDrive --vfs-cache-mode writes --protondrive-2fa=${code} --allow-non-empty"
# just for bug test...  ls -a -l
elif [ "$choice" = "n" ];then
echo "try again... Exiting"
exit
elif [ "$choice" = "n" ];then
exit
fi
fi
# echo " la oss lage protonstrengen"
# echo "rclone mount proton: ProtonDrive --vfs-cache-mode writes --protondrive-2fa=${code} --allow-non-empty"
