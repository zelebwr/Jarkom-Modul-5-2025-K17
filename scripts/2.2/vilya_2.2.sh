#!/bin/bash

# 1. Allow Vilya to ping OUT (Output is allowed by default, but we ensure Input replies are accepted)
# (Stateful inspection usually handles this, but let's be explicit if needed)

# 2. DROP incoming Ping (Echo Request) from ANYONE
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

# 3. Verify
iptables -L -v