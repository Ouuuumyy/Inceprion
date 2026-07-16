#!/bin/bash

set -e

unset MYSQL_HOST
# if a command failed exists immediately this adds strict mode
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Installing MariaDB system tables..."
    mariadb-install-db --user=mysql --basedir=/usr --datadir=/var/lib/mysql
fi
mariadbd --user=mysql --datadir=/var/lib/mysql &
PID="$!"
# & runs the servrer in the background so the script continues executing
until mariadb-admin ping --silent; do
    sleep 1
done


if ! mariadb --socket=/run/mysqld/mysqld.sock -uroot -e "SHOW DATABASES;" | grep -q "^${MYSQL_DATABASE}$"; then

    echo "Initializing MariaDB..."
    
    mariadb --socket=/run/mysqld/mysqld.sock  << EOF
    
    CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
    CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';

    GRANT ALL PRIVILEGES
    ON ${MYSQL_DATABASE}.*
    TO '${MYSQL_USER}'@'%';

    FLUSH PRIVILEGES; 
EOF
fi

mariadb-admin shutdown

wait "$PID"

exec mariadbd --user=mysql --datadir=/var/lib/mysql