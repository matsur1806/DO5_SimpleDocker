#!/bin/bash

if ! brew list fcgi &>/dev/null; then
    brew install fcgi
fi

if ! brew list lighttpd &>/dev/null; then
    brew install lighttpd
fi

FASTCGI_PARAMS_PATH=$(find $(brew --prefix) -name fastcgi_params | head -n 1)
if [ -z "$FASTCGI_PARAMS_PATH" ]; then
    exit 1
fi
cp "$FASTCGI_PARAMS_PATH" ./nginx/fastcgi_params

BREW_PREFIX=$(brew --prefix fcgi)

gcc main.c -o main -I"$BREW_PREFIX/include" -L"$BREW_PREFIX/lib" -lfcgi
if [ $? -ne 0 ]; then
    exit 1
fi

spawn-fcgi -p 8080 ./main

if pgrep nginx >/dev/null; then
    nginx -s stop
    sleep 1
fi

nginx -c "$(pwd)/nginx/nginx.conf"
