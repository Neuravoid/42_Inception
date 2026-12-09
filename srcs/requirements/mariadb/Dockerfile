FROM debian:bookworm
RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*
COPY ./conf/99-server.cnf /etc/mysql/mariadb.conf.d/99-server.cnf 
COPY ./tools/script.sh /usr/local/bin/script.sh
RUN chmod +x /usr/local/bin/script.sh
EXPOSE 3306
ENTRYPOINT ["bash","/usr/local/bin/script.sh"]
