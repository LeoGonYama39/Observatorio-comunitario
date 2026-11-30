FROM php:8.4-fpm

# Instalar dependencias del sistema y extensiones de PHP para Laravel
RUN apt-get update && apt-get install -y \
    git \
    curl \
    unzip \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip intl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Igualar límite de subida de archivos (64M) con phpMyAdmin y Nginx
RUN printf "upload_max_filesize = 64M\npost_max_size = 64M\n" > /usr/local/etc/php/conf.d/uploads.ini

# Incluir Composer oficial
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

RUN git config --global --add safe.directory /var/www/html
