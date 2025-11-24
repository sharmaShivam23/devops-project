# Use official PHP + Apache image with required extensions
FROM php:8.2-apache

# Install system deps for mysqli, pdo_mysql, zip, etc.
RUN apt-get update && apt-get install -y \
    libzip-dev \
    unzip \
    libonig-dev \
 && docker-php-ext-install mysqli pdo pdo_mysql

# Enable apache mod_rewrite if required
RUN a2enmod rewrite

# Copy application files
COPY . /var/www/html/

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html \
 && find /var/www/html -type d -exec chmod 755 {} \; \
 && find /var/www/html -type f -exec chmod 644 {} \;

EXPOSE 80

# Use default command from base image
