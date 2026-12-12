FROM debian:bookworm
RUN apt-get update && apt-get install -y php-fpm php-mysql curl mariadb-client php-zip && curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && rm -rf /var/lib/apt/lists/* 
RUN mv wp-cli.phar /usr/local/bin/wp
RUN sed -i 's/listen = .*/listen = 0.0.0.0:9000/' /etc/php/8.2/fpm/pool.d/www.conf 
RUN chmod +x /usr/local/bin/wp
COPY tools/script.sh /usr/local/bin/script.sh
RUN chmod +x /usr/local/bin/script.sh
EXPOSE 9000
ENTRYPOINT ["bash","/usr/local/bin/script.sh"]
