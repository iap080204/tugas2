# Gunakan image PHP dengan Apache
FROM php:8.2-apache

# Install ekstensi mysqli untuk koneksi MySQL
RUN docker-php-ext-install mysqli

# Salin kode aplikasi ke folder webserver
COPY ./ /var/www/html/

# Set permission folder (optional)
RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80
