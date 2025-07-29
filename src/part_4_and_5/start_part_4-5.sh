#!/bin/bash
export DOCKER_BUILDKIT=1
sudo docker build -t myfastcgi-nginx .

sudo docker run -d -p 81:80 -v /home/marguele/nginx:/etc/nginx myfastcgi-nginx
