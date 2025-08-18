#!/bin/bash
set -euxo pipefail

# update packages and install Nginx
sudo dnf -y update
sudo dnf -y install nginx

#Enable to start and install Nginx
sudo systemctl enable nginx
sudo systemctl start nginx

#Replace default index page
sudo tee /usr/share/nginx/html/index.html > /dev/null <<EOF

<html>
<h1>EC2 is up and seving Nginx!</h1>
<p>Welcome to your Nginx server running on an EC2 instance.</p>
</html>
EOF