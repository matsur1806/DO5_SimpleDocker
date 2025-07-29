FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    gcc \
    spawn-fcgi \
    libfcgi-dev \
    nginx \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m appuser \
 && mkdir -p /var/lib/nginx/body \
 && chown -R appuser:appuser /var/lib/nginx

WORKDIR /app

COPY main.c .
RUN gcc -o server main.c -lfcgi

COPY nginx/nginx.conf /etc/nginx/nginx.conf

# COPY fastcgi_params /etc/nginx/fastcgi_params

EXPOSE 80

USER appuser

HEALTHCHECK --interval=30s --timeout=5s CMD curl -f http://localhost/ || exit 1

CMD ["/bin/bash", "-c", "spawn-fcgi -p 8080 /app/server & nginx -g 'daemon off;'"]
