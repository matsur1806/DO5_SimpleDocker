#!/bin/bash
export DOCKER_CONTENT_TRUST=1
sudo docker build -t myfastcgi-nginx .

sudo docker run --rm -d -p 80:80 --user root myfastcgi-nginx
