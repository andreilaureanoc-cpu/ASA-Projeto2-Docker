FROM nginx
RUN apt update
RUN apt -y install iputils-ping curl
RUN printf '%s\n' \
    'stream {' \
    '    upstream wordpress { server webserver:80; }' \
    '    server { listen 8080; proxy_pass wordpress; }' \
    '}' >> /etc/nginx/nginx.conf
EXPOSE 8080
