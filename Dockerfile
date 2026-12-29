
FROM php:8.3-apache

# Instalar dependencias del sistema y extensiones PHP
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    default-mysql-client \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    zlib1g-dev \
    sendmail && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install -j$(nproc) \
    mysqli \
    pdo \
    pdo_mysql \
    gd && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Habilitar módulos necesarios
RUN a2enmod rewrite

# Copiar el código fuente
COPY src/ /var/www/html/

WORKDIR /var/www/html/

# Configurar permisos y Apache
RUN chown -R www-data:www-data /var/www/html && \
    chmod -R 755 /var/www/html && \
    echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Puerto de Apache
EXPOSE 80

# Iniciar Apache
CMD ["apache2-foreground"]
