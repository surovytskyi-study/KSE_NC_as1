#!/bin/bash

set -e

echo "*Updating system..."
sudo apt-get update -y

for pkg in traceroute finger; do
    if dpkg -l | grep -q "^ii  $pkg "; then
        echo "!Package $pkg already installed"
    else
        echo "*Installing $pkg..."
        sudo apt-get install -y $pkg
    fi
done

echo "*Creating folder /etc/starman/cfg..."
sudo mkdir -p /etc/starman/cfg
sudo touch /etc/starman/cfg/config.txt

if [ -f ./simpleService.sh ]; then
    echo "*Installing simpleService.sh to /etc/..."
    sudo cp ./simpleService.sh /etc/simpleService.sh
    sudo chmod +x /etc/simpleService.sh
else
    echo "!simpleService.sh not found in current directory"
    exit 1
fi

for file in simpleService.service simpleService.timer; do
    if [ -f "./$file" ]; then
        echo "*Installing $file to /etc/systemd/system/..."
        sudo cp "./$file" /etc/systemd/system/
    else
        echo "!$file not found in current directory"
        exit 1
    fi
done

echo "*Reloading systemd..."
sudo systemctl daemon-reload

echo "*Enabling and starting timer..."
sudo systemctl enable --now simpleService.timer
