FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    gcc \
    spawn-fcgi \
    libfcgi-dev \
    nginx \
    curl \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m appuser \
 && mkdir -p /var/lib/nginx /var/log/nginx /run/nginx \
 && chown -R appuser:appuser /var/lib/nginx /var/log/nginx /run/nginx \
 && find / -xdev -type f -perm /6000 -exec chmod a-s {} \; 2>/dev/null || true

WORKDIR /app

COPY main.c .
RUN gcc -o server main.c -lfcgi \
 && chmod 755 server

COPY nginx/nginx.conf /etc/nginx/nginx.conf
RUN rm -f /etc/nginx/sites-enabled/default

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -fs http://localhost/ || exit 1

USER appuser

CMD ["sh", "-c", "spawn-fcgi -p 8080 /app/server & nginx -g 'daemon off;'"]