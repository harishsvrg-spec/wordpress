# You can change this to a different version of Wordpress available at
# https://hub.docker.com/_/wordpress
FROM wordpress:latest

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    magic-wormhole \
    ca-certificates && \
    update-ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN usermod -s /bin/bash www-data
RUN chown www-data:www-data /var/www
USER www-data:www-data
