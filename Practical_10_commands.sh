#!/bin/bash
# Practical 10 - Cloud computing service models: IaaS, PaaS, SaaS
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# IaaS: you get a raw VM and manage OS, software and updates yourself.
# Run these on the Ubuntu VM (cloud or local) to show what YOU control:
uname -a
lsb_release -a
sudo apt update
sudo apt install nginx -y
systemctl status nginx --no-pager
curl -I http://localhost

# PaaS (example: Google App Engine / Heroku): you deploy code, the platform manages the OS and runtime.
# SaaS (example: Gmail, Google Docs, Microsoft 365): you only use the finished application.
# For PaaS and SaaS, take screenshots of the service console/app and note what you do NOT manage.

# Cleanup
sudo apt remove nginx -y
