FROM palamar/mx-php-fpm:8.2 
RUN apk add --no-cache --virtual .build-deps \
    g++ \
    autoconf \ 
    make \
    && pecl install xdebug \
    && docker-php-ext-enable redis xdebug \
    && docker-php-source delete \
    && apk del --no-cache .build-deps \ 
    && rm -rf /tmp/* /var/cache/* /var/www/* /usr/src/php.tar.xz /usr/local/bin/phpdbg

EXPOSE 9000 
 
