# Root'suz, salt okunur kok dosya sistemiyle calisan statik nginx.
# Taban ozete sabitli (multi-arch index). Guncellerken etiket + ozeti birlikte degistir.
# nginxinc/nginx-unprivileged kullanilmadi: kararli dali 1.30.6'da kaldi
# (CVE-2026-123007 vb. icin 1.30.9+ gerekiyor); ayni yapi burada kuruluyor.
# -slim: perl/njs/xslt/image-filter modulleri yok (yapilandirma kullanmiyor).
FROM nginx:1.30.9-alpine-slim@sha256:2192246648c6f5e77d39051cc572201eca0eb006a4bad0347eeab4768415b682

# 1) Taban yeniden derlenmeden Alpine'e gelen guvenlik duzeltmelerini al (busybox vb.)
# 2) Calisma zamaninda gerekmeyenleri sil: paket yoneticisi, sertifika paketi
#    (nginx disari baglanmiyor), envsubst ve resmi giris betikleri (sablon/env yok)
RUN apk upgrade --no-cache \
 && apk del --no-cache apk-tools libapk ca-certificates-bundle alpine-keys gettext-envsubst libintl \
 && rm -rf /docker-entrypoint.sh /docker-entrypoint.d /etc/apk/cache /var/cache/apk

COPY infra/nginx/nginx.conf /etc/nginx/nginx.conf
COPY infra/nginx/default.conf /etc/nginx/conf.d/default.conf
COPY favicon.ico index.html 404.html style.css main.js /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/

# 8080: site, 8081: saglik kontrolu (yalniz kubelet)
EXPOSE 8080 8081
USER 101:101

ENTRYPOINT ["nginx", "-g", "daemon off;"]
CMD []
