#!/bin/bash

# 1. Allow Vilya (10.72.1.202) to access DNS (UDP & TCP port 53)
iptables -A INPUT -s 10.72.1.202 -p udp --dport 53 -j ACCEPT
iptables -A INPUT -s 10.72.1.202 -p tcp --dport 53 -j ACCEPT

# 2. Block everyone else from accessing DNS
iptables -A INPUT -p udp --dport 53 -j DROP
iptables -A INPUT -p tcp --dport 53 -j DROP

# 3. Verify
iptables -L -v