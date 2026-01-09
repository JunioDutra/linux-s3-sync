FROM alpine:latest

# Install rclone and cronie (cron for Alpine)
RUN apk add --no-cache \
    rclone \
    dcron \
    bash

# Create cron log file
RUN touch /var/log/cron.log

# Create rclone config directory
RUN mkdir -p /root/.config/rclone

# Copy crontab file
COPY crontab /etc/crontabs/root

# Set proper permissions
RUN chmod 0644 /etc/crontabs/root

# Create entrypoint script
RUN echo '#!/bin/bash' > /entrypoint.sh && \
    echo 'crond -f -d 8 2>&1 | grep -v "setpgid"' >> /entrypoint.sh && \
    chmod +x /entrypoint.sh

# Start crond via entrypoint
CMD ["/entrypoint.sh"]
