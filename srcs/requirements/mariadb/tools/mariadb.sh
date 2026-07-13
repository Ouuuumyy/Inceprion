#!/bin/bash

set -e
# if a command failed exists immediately this adds strict mode
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

mariadbd --user=mysql --datadir=/var/lib/mysql &
PID="$!"
# & runs the servrer in the background so the script continues executing
until mariadb-admin ping --silent; do
    sleep 1
done

if ! mariadb -e "SHOW DATABASES;" | grep -q "^${MYSQL_DATABASE}$"; then

    echo "Initializing MariaDB..."
    
    mariadb  << EOF
    --ALTER USER 'root'@'localhost'
    --IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
    
    CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
    CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';

    GRANT ALL PRIVILEGES
    ON ${MYSQL_DATABASE}.*
    TO '${MYSQL_USER}'@'%';

    FLUSH PRIVILEGES; 
EOF
fi

mariadb-admin -u root shutdown

wait "$PID"

exec mariadbd --user=mysql --datadir=/var/lib/mysql