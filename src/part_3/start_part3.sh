#!/bin/bash

sudo apt update
sudo apt install -y libfcgi-dev spawn-fcgi nginx curl gcc

cp /etc/nginx/fastcgi_params ./nginx/fastcgi_params

gcc main.c -o main -lfcgi
if [ $? -ne 0 ]; then
    exit 1
fi

pkill -f "./main" || true

spawn-fcgi -p 8080 ./main

if pgrep nginx >/dev/null; then
    sudo nginx -s stop
    sleep 1
fi

sudo nginx -c "$(pwd)/nginx/nginx.conf"
