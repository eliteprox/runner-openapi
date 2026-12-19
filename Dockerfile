FROM nginxinc/nginx-unprivileged:1.29-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY runners /usr/share/nginx/html/runners

EXPOSE 8080
