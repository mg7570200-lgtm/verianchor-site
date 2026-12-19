# VeriAnchor website — static files served by nginx (non-root).
# Build:  docker build -t verianchor-site .
# Run:    docker run -p 8080:8080 verianchor-site   → http://localhost:8080
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html favicon.svg hero-a.jpg hero-b.jpg hero-center.jpg hero-left.jpg hero-right.jpg /usr/share/nginx/html/
COPY en/    /usr/share/nginx/html/en/
COPY demo/  /usr/share/nginx/html/demo/
COPY demo2/ /usr/share/nginx/html/demo2/
COPY demo3/ /usr/share/nginx/html/demo3/
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -q -O /dev/null http://127.0.0.1:8080/ || exit 1
