FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y php php-mysql wget && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/html && \
    wget "https://github.com/vrana/adminer/releases/download/v5.5.0/adminer-5.5.0.php" -O /var/www/html/index.php && \
    chown -R www-data:www-data /var/www/html

WORKDIR /var/www/html

ENTRYPOINT ["php", "-S", "0.0.0.0:8080"]