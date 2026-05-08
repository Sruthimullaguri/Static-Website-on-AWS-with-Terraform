#!/bin/bash

# Install nginx
amazon-linux-extras install nginx1 -y

# Install AWS CLI for testing S3 access from EC2
yum install -y awscli

# Start nginx
systemctl start nginx

# Enable nginx on reboot
systemctl enable nginx

# Copy the website page from S3 to Nginx
aws s3 cp s3://${bucket_name}/index.html /usr/share/nginx/html/index.html

# Restart nginx after copying the page
systemctl restart nginx
