# Infin8ty v2 Docker Image
FROM nginx:alpine

# Install curl for health check
RUN apk add --no-cache curl

# Set working directory
WORKDIR /usr/share/nginx/html

# Copy website files in correct order for better caching
# Copy HTML files first (most likely to change)
COPY *.html ./

# Copy CSS and JS files
COPY styles.css script.js config.js ./

# Copy images and icons
COPY logo.png favicon.ico ./

# Copy nginx configuration
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Set proper permissions
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/health || exit 1

# Start nginx
CMD ["nginx", "-g", "daemon off;"]