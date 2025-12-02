#!/bin/bash
# 1. Bootstrap
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# 2. Install
apt-get update
apt-get install apache2 -y
echo "Welcome to IronHills" > /var/www/html/index.html

# 3. Start
service apache2 start

# 4. Revert to Narya
echo "nameserver 10.72.1.203" > /etc/resolv.conf
echo "IronHills Ready"