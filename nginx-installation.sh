#!/bin/bash

apt update -y
apt install nginx -y

systemctl enable nginx
systemctl start nginx

echo "<h1>3-Tier Architecture using Terraform</h1>" > /var/www/html/index.html