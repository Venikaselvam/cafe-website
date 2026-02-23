# Step 1: Web server Nginx use panrom
FROM nginx:alpine

# Step 2: Namma folder-la irukura files-ah Nginx folder-ku copy panrom
COPY . /usr/share/nginx/html

# Step 3: Default web port-ah expose panrom
EXPOSE 80