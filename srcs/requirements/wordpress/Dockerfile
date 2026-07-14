FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y \
    php-fpm \
    php-mysql \
    php-cli \
    curl && \
    rm -rf /var/lib/apt/lists/*

COPY conf/www.conf  /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/wordpress.sh /usr/local/bin

RUN chmod +x /usr/local/bin/wordpress.sh

ENTRYPOINT ["wordpress.sh"]


