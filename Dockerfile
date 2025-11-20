# Build stage
FROM emscripten/emsdk:3.1.72 as builder

WORKDIR /app

# Copy source
COPY . .

# Install build tools
RUN apt-get update && apt-get install -y \
    python3-pip \
    && pip install meson ninja

# Build
RUN bash build-wasm.sh && cp index.html web-dist/

# Runtime stage
FROM nginx:alpine

# Copy built files
COPY --from=builder /app/web-dist /usr/share/nginx/html

# Configure nginx for SPA
RUN echo 'server { \
    listen 80; \
    location / { \
        root /usr/share/nginx/html; \
        try_files $uri $uri/ /index.html; \
    } \
    location ~* \.(wasm|js)$ { \
        root /usr/share/nginx/html; \
        add_header Cache-Control "public, max-age=31536000, immutable"; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
