# Use the official Nginx base image
FROM nginx:latest

# Set metadata labels for the image
LABEL maintainer="your-email@example.com"
LABEL description="Simple Nginx web server container"
LABEL version="1.0"

# Install additional packages (optional)
# RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Copy custom nginx configuration file (if needed)
# COPY nginx.conf /etc/nginx/nginx.conf

# Copy index.html to the Nginx document root
COPY ./index.html /usr/share/nginx/html/

# Set working directory
WORKDIR /usr/share/nginx/html

# Expose port 80 for HTTP traffic
EXPOSE 80

# Expose port 443 for HTTPS traffic (optional)
# EXPOSE 443

# Health check to verify container is running properly
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD curl -f http://localhost/ || exit 1

# Set environment variables (optional)
ENV NGINX_HOST=localhost
ENV NGINX_PORT=80

# Default command to run Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
