#!/bin/sh

set -e

mkdir -p /var/run/mysqld
chown -R mysql:mysql /var/run/mysqld

MYSQL_DATABASE=$MYSQL_DATABASE
MYSQL_USER=$MYSQL_USER
MYSQL_USERPASS=$(grep 'MYSQL_USERPASS=' /run/secrets/credentials.txt | cut -d '=' -f2)
ROOT_PASS=$(grep 'ROOT_PASS=' /run/secrets/credentials.txt | cut -d '=' -f2)

if [ ! -d "/var/lib/mysql/$MYSQL_DATABASE" ]; then
cat >/tmp/init.sql << EOF
    CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;
    CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_USERPASS';
    GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';
    ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PASS';
    FLUSH PRIVILEGES;
EOF

    exec mariadbd --init-file=/tmp/init.sql
fi
    exec mariadbd