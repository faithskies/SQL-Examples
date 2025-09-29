
##### Check for cronjobs 

On Rocky9, 
    sudo dnf install cronie   || install cron service 
    sudo systemctl enable crond 
    sudo systemctl start crond
    sudo systemctl status crond

    crontab -e
        ## * * * * * echo "It is working!" >> /tmp/cron_test.log

    crontab -l  
        ## (will give you the list of cron jobs) 

    tail -f /var/log/cron
        ##  To check if the cron job was executed successfully, you can view the cron logs


-----------------------------------------------------------------------------

##### Cron job runs every hour, and logs to this location /home/logs/cron_hourly_script_2024-10-10.log

#!/bin/bash

# Get the current date
CUR_DATE="$(date '+%Y-%m-%d')"
LOGFILE="/home/logs/cron_hourly_script_$CUR_DATE.log"

# Log the start of the script
echo "Starting script at $(date)" >> $LOGFILE

# Your command to interact with RabbitMQ and log the output

docker exec queue rabbitadmin list queues vhost name state node consumers consumer_utilisation messages | grep 'v1.example.*\|vhost' >> $LOGFILE 2>&1
echo "More details... " >> $LOGFILE
docker exec queue rabbitadmin list queues vhost name messages_ready messages_unacknowledged messages_persistent | grep ' v1.example.*\|vhost' >> $LOGFILE 2>&1

# Log the end of the script
echo "Script finished at $(date)" >> $LOGFILE


--------------------------------------------------------------------------------------------------


##### cronjob to delete these rabbit-queue logs older than 30 days. this script runs everyday at midnight

#!/bin/bash

# Define the directory containing the logs
LOG_DIR="/home/logs"

# Find and delete log files older than 30 days
find "$LOG_DIR" -type f -name "*.log" -mtime +30 -exec rm -f {} \;