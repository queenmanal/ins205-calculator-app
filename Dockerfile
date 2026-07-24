# Use a lightweight web server image to serve the static calculator app
FROM nginx:alpine

# Remove the default nginx welcome page
RUN rm -rf /usr/share/nginx/html/*

# Copy our single-file web app into nginx's web root
COPY index.html /usr/share/nginx/html/index.html

# Nginx listens on port 80 by default
EXPOSE 80

# Default nginx command already serves the content, so no CMD override needed
