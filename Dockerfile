# ── nginx-demo Dockerfile ──────────────────────────────────────────────────────
# Serves a static site via nginx on port 80.
# Uses the lightweight Alpine-based official image (~5 MB).

FROM nginx:alpine

# Copy static site into nginx's default document root
COPY html/ /usr/share/nginx/html/

# (Optional) Use a custom nginx config
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose HTTP port
EXPOSE 80

# nginx starts automatically — no CMD needed (inherited from base image)
