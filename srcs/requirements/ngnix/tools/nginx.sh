#!/bin/bash

set -e 

if [ ! -f /etc/nginx/ssl/inception.crt ]; then
    echo "Generating self-signed SSL Certificate..."
    
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/nginx/ssl/inception.key \
        -out /etc/nginx/ssl/inception.crt \
        -subj "/C=MA/ST=Marrakesh-Safi/L=BenGuerir/O=42/OU=1337/CN=${DOMAIN_NAME}"
        
    echo "Certificate generated successfully."
fi

exec nginx -g "daemon off;"

