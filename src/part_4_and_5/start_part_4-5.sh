#!/bin/bash
export DOCKER_BUILDKIT=1
docker build -t myfastcgi-nginx .

docker run -d -p 81:80 -v /home/marguele/nginx:/etc/nginx myfastcgi-nginx
