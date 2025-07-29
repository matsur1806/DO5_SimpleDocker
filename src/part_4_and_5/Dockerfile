FROM debian:bookworm

RUN useradd -m appuser

RUN apt-get update && apt-get install -y \ 
    gcc \
    spawn-fcgi \
    libfcgi-dev \
    nginx \
    && rm -rf /var/lib/apt/lists/*

COPY main.c /app/main.c

COPY nginx/nginx.conf /etc/nginx/nginx.conf

COPY fastcgi_params /etc/nginx/fastcgi_params

RUN gcc -o /app/server /app/main.c -lfcgi

RUN mkdir -p /var/lib/nginx/body && chown -R appuser: appuser /var/lib/nginx

EXPOSE 81

HEALTHCHECK --interval=30s --timeout=5s CMD curl -f http://localhost:81/ || exit 1

CMD spawn-fcgi -p 8080 /app/server && nginx -g "daemon off;"