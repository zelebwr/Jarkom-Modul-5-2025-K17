#!/bin/bash
# 1. Bootstrap
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# 2. Install
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y isc-dhcp-relay

# 3. Configure
cat > /etc/default/isc-dhcp-relay <<EOF
SERVERS="10.72.1.202"
INTERFACES="eth0 eth1 eth2"
OPTIONS=""
EOF

# 4. Start
sysctl -w net.ipv4.ip_forward=1
service isc-dhcp-relay restart

# 5. Revert to Narya
echo "nameserver 10.72.1.203" > /etc/resolv.conf
echo "Wilderland Ready"