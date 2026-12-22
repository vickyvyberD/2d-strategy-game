FROM public.ecr.aws/nginx/nginx-unprivileged:1.30-alpine
# Without this, browsers can keep showing the old page after a rebuild
RUN echo 'add_header Cache-Control no-cache;' > /etc/nginx/conf.d/no-cache.conf
WORKDIR /usr/share/nginx/html
# The game runs entirely in the browser, so src/server.js is not needed here
COPY src/*.html .
COPY src/assets assets
COPY src/css css
COPY src/js js
COPY src/sounds sounds
