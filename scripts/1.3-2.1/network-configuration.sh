# /etc/network/interfaces - Osgiliath
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp
    post-up sysctl -w net.ipv4.ip_forward=1
    up iptables -t nat -A POSTROUTING -s 10.72.0.0/23 -o eth0 -j SNAT --to-source 192.168.122.241

# Link A8: To Moria
auto eth1
iface eth1 inet static
	address 10.72.1.217
	netmask 255.255.255.252
    # Routes to Moria Branch
    up ip route add 10.72.1.208/30 via 10.72.1.218
    up ip route add 10.72.1.220/30 via 10.72.1.218
    up ip route add 10.72.1.128/26 via 10.72.1.218
    up ip route add 10.72.1.192/29 via 10.72.1.218

# Link A10: To Rivendell
auto eth2
iface eth2 inet static
	address 10.72.1.225
	netmask 255.255.255.252
    # Routes to Rivendell Branch
    up ip route add 10.72.1.200/29 via 10.72.1.226

# Link A11: To Minastir
auto eth3
iface eth3 inet static
	address 10.72.1.229
	netmask 255.255.255.252
    # Routes to Minastir Branch
    up ip route add 10.72.0.0/24 via 10.72.1.230
    up ip route add 10.72.1.232/30 via 10.72.1.230
    up ip route add 10.72.1.212/30 via 10.72.1.230
    up ip route add 10.72.1.236/30 via 10.72.1.230
    up ip route add 10.72.1.0/25 via 10.72.1.230




# /etc/network/interfaces - Moria
auto lo
iface lo inet loopback

# Link A8: To Osgiliath (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.218
	netmask 255.255.255.252
	gateway 10.72.1.217
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A6: To IronHills
auto eth1
iface eth1 inet static
	address 10.72.1.209
	netmask 255.255.255.252

# Link A9: To Wilderland
auto eth2
iface eth2 inet static
	address 10.72.1.221
	netmask 255.255.255.252
    # Routes to Wilderland Branch
    up ip route add 10.72.1.128/26 via 10.72.1.222
    up ip route add 10.72.1.192/29 via 10.72.1.222



# /etc/network/interfaces - Wilderland
auto lo
iface lo inet loopback

# Link A9: To Moria (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.222
	netmask 255.255.255.252
	gateway 10.72.1.221
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A3: To Durin
auto eth1
iface eth1 inet static
	address 10.72.1.129
	netmask 255.255.255.192

# Link A4: To Khamul
auto eth2
iface eth2 inet static
	address 10.72.1.193
	netmask 255.255.255.248




# /etc/network/interfaces - Rivendell
auto lo
iface lo inet loopback

# Link A10: To Osgiliath (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.226
	netmask 255.255.255.252
	gateway 10.72.1.225
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A5: To Vilya & Narya
auto eth1
iface eth1 inet static
	address 10.72.1.201
	netmask 255.255.255.248




# /etc/network/interfaces - Minastir
auto lo
iface lo inet loopback
	up /root/1.4.sh

# Link A11: To Osgiliath (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.230
	netmask 255.255.255.252
	gateway 10.72.1.229
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A12: To Pelargir
auto eth1
iface eth1 inet static
	address 10.72.1.233
	netmask 255.255.255.252
    # Routes to Pelargir Branch
    up ip route add 10.72.1.236/30 via 10.72.1.234
    up ip route add 10.72.1.212/30 via 10.72.1.234
    up ip route add 10.72.1.0/25 via 10.72.1.234

# Link A1: To Elendil & Isildur
auto eth2
iface eth2 inet static
	address 10.72.0.1
	netmask 255.255.255.0




# /etc/network/interfaces - Pelargir
auto lo
iface lo inet loopback

# Link A12: To Minastir (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.234
	netmask 255.255.255.252
	gateway 10.72.1.233
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A13: To AnduinBanks
auto eth1
iface eth1 inet static
	address 10.72.1.237
	netmask 255.255.255.252
    # Routes to Anduin Branch
    up ip route add 10.72.1.0/25 via 10.72.1.238

# Link A7: To Palantir
auto eth2
iface eth2 inet static
	address 10.72.1.213
	netmask 255.255.255.252




# /etc/network/interfaces - AnduinBanks
auto lo
iface lo inet loopback
	up /root/1.4.sh

# Link A13: To Pelargir (Upstream)
auto eth0
iface eth0 inet static
	address 10.72.1.238
	netmask 255.255.255.252
	gateway 10.72.1.237
    post-up sysctl -w net.ipv4.ip_forward=1

# Link A2: To Gilgalad & Cirdan
auto eth1
iface eth1 inet static
	address 10.72.1.1
	netmask 255.255.255.128




# /etc/network/interfaces - Vilya
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.202
	netmask 255.255.255.248
	gateway 10.72.1.201
    # Point DNS to Narya (its neighbor)
    dns-nameservers 10.72.1.203




# /etc/network/interfaces - Narya
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.203
	netmask 255.255.255.248
	gateway 10.72.1.201
    # Points to itself (localhost) or leave blank since it IS the DNS
    dns-nameservers 127.0.0.1




# /etc/network/interfaces - IronHills
auto lo
iface lo inet loopback
	up /root/1.4.sh

auto eth0
iface eth0 inet static
	address 10.72.1.210
	netmask 255.255.255.252
	gateway 10.72.1.209
    dns-nameservers 10.72.1.203




# /etc/network/interfaces - Palantir
auto lo
iface lo inet loopback
	up /root/1.4.sh

auto eth0
iface eth0 inet static
	address 10.72.1.214
	netmask 255.255.255.252
	gateway 10.72.1.213
    dns-nameservers 10.72.1.203




# /etc/network/interfaces - Elendil
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp




# /etc/network/interfaces - Isildur
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp




# /etc/network/interfaces - Gilgalad
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp




# /etc/network/interfaces - Cirdan
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp




# /etc/network/interfaces - Durin
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp




# /etc/network/interfaces - Khamul
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp