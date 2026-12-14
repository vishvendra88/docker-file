# Stage 1: Builder stage (prepare/build static files)
FROM alpine:latest AS builder

WORKDIR /build
COPY index.html .

# Any build or optimization steps run here; build tools stay out of the final image.


# Stage 2: Production stage (serve with nginx:latest)
FROM nginx:latest

# Copy index.html from the builder stage to Nginx's web root
COPY --from=builder /build/index.html /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
