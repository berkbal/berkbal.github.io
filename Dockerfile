# Taban ozete sabitli (multi-arch index). Guncellerken etiket + ozeti birlikte degistir.
# -slim: perl/njs/xslt/image-filter modulleri yok (yapilandirma kullanmiyor);
# port 80, kullanici ve giris betigi ayni.
FROM nginx:1.30.9-alpine-slim@sha256:2192246648c6f5e77d39051cc572201eca0eb006a4bad0347eeab4768415b682

# Taban yeniden derlenmeden Alpine'e gelen guvenlik duzeltmelerini al (busybox vb.)
RUN apk upgrade --no-cache

COPY infra/nginx/default.conf /etc/nginx/conf.d/default.conf
COPY favicon.ico index.html 404.html style.css main.js /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/

CMD ["nginx", "-g", "daemon off;"]
