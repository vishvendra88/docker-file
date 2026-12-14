# ==========================================
# Stage 1: Builder Stage
# Prepares and optimizes the static website
# ==========================================
FROM alpine:latest AS builder

WORKDIR /build
COPY index.html .

# Prepare production output in /dist (strip empty lines & validate file)
RUN mkdir -p /dist \
    && sed '/^[[:space:]]*$/d' index.html > /dist/index.html \
    && test -s /dist/index.html


# ==========================================
# Stage 2: Production Stage
# Final lightweight runtime with nginx:latest
# ==========================================
FROM nginx:latest

# Copy built index.html from Stage 1 (builder) into Nginx web root
COPY --from=builder /dist/index.html /usr/share/nginx/html/

# Expose HTTP port 80
EXPOSE 80

# Keep Nginx running in foreground inside container
CMD ["nginx", "-g", "daemon off;"]
