# MIDAS — Image PHP 8.2 + Apache avec les extensions nécessaires.
FROM php:8.2-apache

# Extensions : pdo_mysql (BD), gd (WebP), plus outils utiles
RUN apt-get update && apt-get install -y \
      libpng-dev libjpeg-dev libwebp-dev libfreetype6-dev \
    && docker-php-ext-configure gd --with-jpeg --with-webp --with-freetype \
    && docker-php-ext-install pdo_mysql gd \
    && a2enmod rewrite headers \
    && rm -rf /var/lib/apt/lists/*

# Autoriser les .htaccess (RewriteRule) dans le docroot
RUN sed -ri 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf

WORKDIR /var/www/html
