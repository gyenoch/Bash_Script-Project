#!/bin/bash

ls /var/run/httpd/httpd.pid

if [ $? -eq 0 ]; 
then
    echo "Httpd process is running.."
else
    echo "Httpd process is NOT running.."
    echo "Starting process"
    systemctl start httpd
fi
