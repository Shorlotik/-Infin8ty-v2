# Infin8ty v2 Docker Image
FROM nginx:alpine

# Install curl for health check
RUN apk add --no-cache curl

# Set working directory
WORKDIR /usr/share/nginx/html

# Copy only necessary website files
COPY index.html .
COPY *.html .
COPY styles.css .
COPY script.js .
COPY logo.png .

# Copy nginx configuration
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/health || exit 1

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
