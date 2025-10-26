#!/bin/bash

echo "#################################################"
date
# ls /var/run/httpd/httpd.pid

if [-f  /var/run/httpd/httpd.pid ]; 
then
    echo "Httpd process is running.."
else
    echo "Httpd process is NOT running.."
    echo "Starting process"
    systemctl start httpd
    if [ $? -eq 0 ];
    then
        echo "Process started successfully"
    else
        echo "Process Starting Failed, contact the admin"
    fi
fi
echo "#################################################"
echo
