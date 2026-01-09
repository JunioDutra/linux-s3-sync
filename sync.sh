#!/bin/bash
rclone sync /source/ s3:seu-bucket/destino/ >> /var/log/cron.log 2>&1
