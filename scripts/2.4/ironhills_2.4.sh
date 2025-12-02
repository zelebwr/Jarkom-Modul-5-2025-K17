#!/bin/bash

# 1. Allow Humans (Elendil/Isildur) on Weekends
iptables -A INPUT -p tcp --dport 80 -s 10.72.0.0/24 -m time --weekdays Sat,Sun -j ACCEPT

# 2. Allow Dwarves (Durin) on Weekends
iptables -A INPUT -p tcp --dport 80 -s 10.72.1.128/26 -m time --weekdays Sat,Sun -j ACCEPT

# 3. Allow The Traitor (Khamul) on Weekends
iptables -A INPUT -p tcp --dport 80 -s 10.72.1.192/29 -m time --weekdays Sat,Sun -j ACCEPT

# 4. DROP all other Web Traffic
# This blocks Elves (Gilgalad) AND blocks Humans/Dwarves on Weekdays
iptables -A INPUT -p tcp --dport 80 -j DROP

# 5. Show Rules
iptables -L -v