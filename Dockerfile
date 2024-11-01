FROM php:8.1-apache

# Instala las extensiones necesarias para Laravel
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    zip \
    unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install pdo pdo_mysql zip gd

# Instala Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Configura la carpeta de trabajo
WORKDIR /var/www/html

# Copia el archivo composer.json y composer.lock para instalar dependencias
COPY composer.json composer.lock ./

# Ejecuta Composer para instalar dependencias de Laravel
RUN composer install --no-dev --optimize-autoloader

# Copia el resto del código del proyecto
COPY . .

# Configura permisos y habilita mod_rewrite para Laravel
RUN chown -R www-data:www-data /var/www/html \
    && a2enmod rewrite

# Expone el puerto 80
EXPOSE 80

# Este comando puede ser ejecutado manualmente después de levantar el contenedor
# RUN php artisan key:generate