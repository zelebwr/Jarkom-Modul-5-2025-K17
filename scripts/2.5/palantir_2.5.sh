#!/bin/bash

# Define Subnets
# Elves (Gilgalad) = 10.72.1.0/25
# Humans (Elendil) = 10.72.0.0/24

# 1. Allow Elves (07:00 - 15:00)
iptables -A INPUT -p tcp --dport 80 -s 10.72.1.0/25 -m time --timestart 07:00 --timestop 15:00 -j ACCEPT

# 2. Allow Humans (17:00 - 23:00)
iptables -A INPUT -p tcp --dport 80 -s 10.72.0.0/24 -m time --timestart 17:00 --timestop 23:00 -j ACCEPT

# 3. DROP all other Web Traffic
iptables -A INPUT -p tcp --dport 80 -j DROP

# 4. Verify
iptables -L -v