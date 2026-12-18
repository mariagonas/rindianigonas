FROM php:8.2-fpm-alpine
RUN apk add --no-cache postgresql-dev
RUN docker-php-ext-install pgsql pdo_pgsql
RUN docker-php-ext-enable pgsql pdo_pgsql
RUN echo "date.timezone = Asia/Makassar" > /usr/local/etc/php/conf.d/timezone.ini
RUN echo "expose_php = Off" > /usr/local/etc/php/conf.d/security.ini
WORKDIR /var/www/html
