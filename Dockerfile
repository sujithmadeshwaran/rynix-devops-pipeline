# Use lightweight official Nginx Alpine image
FROM nginx:alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy custom Nginx server configuration
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Copy portfolio application source files
COPY src/ /usr/share/nginx/html/

# Expose HTTP port 80
EXPOSE 80

# Run Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
