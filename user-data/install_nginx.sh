#!/bin/bash
yum update -y
yum install nginx -y
systemctl start nginx
systemctl enable nginx
echo "My Production App Running" > /usr/share/nginx/html/index.html
