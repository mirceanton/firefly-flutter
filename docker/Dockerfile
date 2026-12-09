# Serves the already-built Flutter web bundle (build/web) — this image does
# not build the app itself. See .github/workflows/release.yml, which runs
# `flutter build web` on the host before invoking `docker buildx build`.
FROM nginx:1.31.11-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY build/web /usr/share/nginx/html

EXPOSE 80
