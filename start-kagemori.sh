#!/bin/bash
KAGEMORI_NGINX_CONFIG="/home/kagemori/nginx/"
KAGEMORI_PYTHON_HOME="/home/kagemori/kagemori"

# Start nginx
nginx -p ${KAGEMORI_NGINX_CONFIG} -p nginx.conf

# Start kagemori
cd ${KAGEMORI_PYTHON_HOME}
source ./venv/bin/activate
python3 app.py
