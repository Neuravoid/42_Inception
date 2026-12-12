#!/bin/sh

set -e

mkdir -p /run/php

MYSQL_USERPASS=$(grep 'MYSQL_USERPASS=' /run/secrets/credentials.txt | cut -d '=' -f2)
WP_ADMIN_PASS=$(grep 'WORDPRESS_ADMIN_PASS=' /run/secrets/credentials.txt | cut -d '=' -f2)
SECOND_USER_PASS=$(grep 'SECOND_PASS=' /run/secrets/credentials.txt | cut -d '=' -f2)

counter=0
until mariadb -h mariadb -u $MYSQL_USER -p"$MYSQL_USERPASS" -e "SELECT 1;" > /dev/null 2>&1
do
    if [ $counter -gt 30 ]; then
        echo "Error." ; exit 1
    else
        sleep 1
        counter=$((counter+1))
    fi
done


mkdir -p /var/www/html


cd /var/www/html
if [ ! -f wp-config.php ]; then
    wp core download --allow-root
    wp config create --dbname="$MYSQL_DATABASE" --dbuser="$MYSQL_USER" --dbpass="$MYSQL_USERPASS" --dbhost="mariadb:3306" --allow-root
    wp core install --url="https://$DOMAIN_NAME" --title="My WP" --admin_user="$WP_ADMIN" --admin_password="$WORDPRESS_ADMIN_PASS" --admin_email="$WP_ADMIN_MAIL" -allow-root
    wp user create "$WP_USER_NAME" "$WP_USER_MAIL" --role=author --user_pass="$SECOND_USER_PASS" --allow-root
fi

chown -R www-data:www-data /var/www/html 
exec php-fpm8.2 -F


