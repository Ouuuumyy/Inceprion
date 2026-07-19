FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y lighttpd && \
    rm -rf /var/lib/apt/lists/*

COPY conf/index.html /var/www/html/index.html

CMD ["lighttpd", "-D", "-f", "/etc/lighttpd/lighttpd.conf"]