#!/bin/bash

# 1. Bootstrap: Use Google to download packages
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# 2. Install DHCP Server
apt-get update
apt-get install isc-dhcp-server -y

# 3. Configure Interface
cat > /etc/default/isc-dhcp-server <<EOF
INTERFACESv4="eth0"
INTERFACESv6=""
EOF

# 4. Configure Subnets (Pointing Clients to Narya)
cp /etc/dhcp/dhcpd.conf /etc/dhcp/dhcpd.conf.bak
cat > /etc/dhcp/dhcpd.conf <<EOF
default-lease-time 600;
max-lease-time 7200;
# IMPORTANT: Tells clients to use Narya (Primary) and Google (Backup)
option domain-name-servers 10.72.1.203, 8.8.8.8;
authoritative;

subnet 10.72.1.200 netmask 255.255.255.248 {}

subnet 10.72.0.0 netmask 255.255.255.0 {
    range 10.72.0.10 10.72.0.250;
    option routers 10.72.0.1;
    option broadcast-address 10.72.0.255;
}

subnet 10.72.1.0 netmask 255.255.255.128 {
    range 10.72.1.10 10.72.1.120;
    option routers 10.72.1.1;
    option broadcast-address 10.72.1.127;
}

subnet 10.72.1.128 netmask 255.255.255.192 {
    range 10.72.1.135 10.72.1.180;
    option routers 10.72.1.129;
    option broadcast-address 10.72.1.191;
}

subnet 10.72.1.192 netmask 255.255.255.248 {
    range 10.72.1.195 10.72.1.198;
    option routers 10.72.1.193;
    option broadcast-address 10.72.1.199;
}
EOF

# 5. Restart
service isc-dhcp-server restart

# 6. Final Step: Point Vilya itself to Narya
echo "nameserver 10.72.1.203" > /etc/resolv.conf

echo "Vilya DHCP Configured"