#!/bin/bash
# this Bash open and close TheHive
#Thehive work on port 9000
cd ~/TheHive-docker || exit 1

if sudo docker-compose ps | grep -q "Up"; then
    echo "TheHive is running..."
    echo "Stopping TheHive..."
    sudo docker-compose down
    echo "TheHive stopped."
else
    echo "TheHive is stopped."
    echo "Starting TheHive..."
    sudo docker-compose up -d
    echo "TheHive started."
fi
