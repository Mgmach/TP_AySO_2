#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-mach .
docker tag web1-mach mgmach/web1-mach
docker push mgmach/web1-mach
docker run -d -p 8080:80 mgmach/web1-mach
