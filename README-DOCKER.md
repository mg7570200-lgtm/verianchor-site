# VeriAnchor website — Docker image

Image: `ghcr.io/mg7570200-lgtm/verianchor-site:latest` (also tagged with the short commit id).
Container port: **8080** (nginx, non-root). No environment variables, no volumes.

Every push to `main` rebuilds the image, checks that it serves `/`, `/en/`, `/demo3/` and the images, and only then pushes it.

Run locally: `docker run -p 8080:8080 ghcr.io/mg7570200-lgtm/verianchor-site:latest` then open http://localhost:8080
