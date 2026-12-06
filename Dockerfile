# syntax=docker/dockerfile:1

# Current stable nginx line (1.30.x on Alpine 3.24 at the time of writing).
# Dependabot bumps this; pin by digest for fully reproducible builds:
#   FROM nginx:1.30-alpine@sha256:8eb04fe3b385090e9aa02961f77398ad09b6bf33ab07f6669a5bb7acce22c0d3
FROM nginx:1.30-alpine

# Site server config, replacing the stock default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Only ship what the site serves. COPY preserves source modes, so no
# chown/chmod layer is needed: nginx only needs read access to these files.
COPY index.html /usr/share/nginx/html/index.html
COPY css/       /usr/share/nginx/html/css/
COPY assets/    /usr/share/nginx/html/assets/

# Served as /Resume.pdf; the page's download button links to the S3 copy,
# which is the canonical one.
COPY Resume.pdf /usr/share/nginx/html/Resume.pdf

# Fail the build on a broken config instead of at container start
RUN nginx -t

EXPOSE 80

# CMD and STOPSIGNAL are inherited from the official nginx image
