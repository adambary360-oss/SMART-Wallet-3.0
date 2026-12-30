FROM php:8.6.0-apache

RUN docker-php-ext-install pdo pdo_mysql


RUN mv "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini" \
    && docker-php-ext-install -j"$(nproc)" mysqli \
    && a2enmod rewrite

WORKDIR /var/www/html
COPY ./src /var/www/html

USER www-data