FROM nginx:1.30.9-alpine-slim@sha256:2192246648c6f5e77d39051cc572201eca0eb006a4bad0347eeab4768415b682

RUN apk upgrade --no-cache \
 && apk del --no-cache apk-tools libapk ca-certificates-bundle alpine-keys gettext-envsubst libintl \
 && rm -rf /docker-entrypoint.sh /docker-entrypoint.d /etc/apk/cache /var/cache/apk

COPY infra/nginx/nginx.conf /etc/nginx/nginx.conf
COPY infra/nginx/default.conf /etc/nginx/conf.d/default.conf
COPY favicon.ico index.html 404.html style.css main.js /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 8080 8081
USER 101:101

ENTRYPOINT ["nginx", "-g", "daemon off;"]
CMD []
