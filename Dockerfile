# Ubuntu ki latest image use karo
FROM ubuntu:latest

# Interactive prompts rokne ke liye
ENV DEBIAN_FRONTEND=noninteractive

# System update aur NGINX install karo
RUN apt-get update && \
    apt-get install -y nginx && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Apni index.html file container mein copy karo
COPY index.html /var/www/html/index.html

# Apni mysite.conf file NGINX config mein copy karo aur default hata do
COPY mysite.conf /etc/nginx/sites-available/mysite.conf
RUN rm -f /etc/nginx/sites-enabled/default && \
    ln -s /etc/nginx/sites-available/mysite.conf /etc/nginx/sites-enabled/mysite.conf

# Port 80 expose karo
EXPOSE 80

# NGINX ko foreground mein Entrypoint ke tor par chalao (taake container band na ho)
ENTRYPOINT ["nginx", "-g", "daemon off;"]
