#!/bin/bash

# 1. Create a "Blacklist" check.
# If an IP is in the 'PORT_SCANNER' list (added recently), DROP ALL traffic (TCP, UDP, ICMP).
# We set the ban duration to 60 seconds (update --seconds 60).
iptables -A INPUT -m recent --name PORT_SCANNER --update --seconds 60 -j DROP

# 2. Track new TCP connections (Scanning usually uses TCP SYN packets).
# Add the source IP to the 'CHECK_PORTS' list.
iptables -A INPUT -p tcp --syn -m recent --name CHECK_PORTS --set

# 3. Check Threshold (15 hits in 20 seconds).
# If the IP in 'CHECK_PORTS' has hit >= 15 times in 20s:
#   a. Log the event.
#   b. Add the IP to the 'PORT_SCANNER' blacklist.
#   c. Drop the packet.

iptables -A INPUT -p tcp --syn -m recent --name CHECK_PORTS --rcheck --seconds 20 --hitcount 15 -j LOG --log-prefix "PORT_SCAN_DETECTED "
iptables -A INPUT -p tcp --syn -m recent --name CHECK_PORTS --rcheck --seconds 20 --hitcount 15 -m recent --name PORT_SCANNER --set -j DROP

# 4. Verify
iptables -L -v