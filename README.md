# Praktikum KomDat JarKom Modul 5

## A. Network Topology

```mermaid
graph TB
	A[NAT1] --> |eth0| B[Osgiliath]
	B --> |eth1| C[Moria] --> |eth1| F[Switch1]
		F --> |e1| G[IronHills<br>Web Server 1</br>]
		C --> |eth2| H[Wilderland]
			H --> |eth1| I[Durin<br>Client - 50 Host</br>]
			H --> |eth2| J[Switch2] --> |e1| K[Khamul<br>Client - 5 Host</br>] 
	
	B --> |eth2| D[Rivendell<br>DHCP Relay</br>] --> |eth1| L[Switch3]
		L --> |e1| M[Vilya<br>DHCP Server</br>]
		L --> |e2| N[Narya<br>DNS Server</br>]
	
	B --> |eth3| E[Minastir<br>DHCP Relay</br>] --> |eth2| Q[Switch4] 
	E --> |eth1| O[Pelargir]
		Q --> |e1| R[Elendil<br>Client - 200 Host</br>]
		Q --> |e2| S[Isildur<br>Client - 30 Host</br>]
	O --> |eth2| T[Palantir<br>Web Sever 2</br>]
	O --> |eth1| P[AnduinBanks<br>DHCP Relay</br>]
		P --> |eth1| U[Switch5]
			U --> |e1| V[Gilgalad<br>Client - 100 Host</br>]
			U --> |e2| W[Cirdan<br>Client - 20 Host</br>]
```

## B. VLSM Tree

```mermaid
graph TD
    Root["Root Network<br>10.72.0.0/23<br>(512 IPs)"]
    
    %% Split 1
    Root --> BranchA["10.72.0.0/24<br>(256 IPs)"]
    Root --> BranchB["10.72.1.0/24<br>(256 IPs)"]

	    %% Assignment A
	    BranchA -.->|Assigned| SubnetA1("<b>Subnet A1 (Minastir)</b><br>Elendil + Isildur<br>10.72.0.0/24")

    %% Split Branch B
    BranchB --> BranchB1["10.72.1.0/25<br>(128 IPs)"]
    BranchB --> BranchB2["10.72.1.128/25<br>(128 IPs)"]

	    %% Assignment B
	    BranchB1 -.->|Assigned| SubnetA2("<b>Subnet A2 (AnduinBanks)</b><br>Gilgalad + Cirdan<br>10.72.1.0/25")

    %% Split Branch B2
    BranchB2 --> BranchC1["10.72.1.128/26<br>(64 IPs)"]
    BranchB2 --> BranchC2["10.72.1.192/26<br>(64 IPs)"]

	    %% Assignment C
	    BranchC1 -.->|Assigned| SubnetA3("<b>Subnet A3 (Wilderland)</b><br>Durin<br>10.72.1.128/26")

    %% Split Branch C2
    BranchC2 --> BranchD1["10.72.1.192/27<br>(32 IPs)</br>"]
    BranchC2 --> BranchD2["10.72.1.224/27<br>(32 IPs)</br>"]

	%% Split Branch D1
    BranchD1 --> BranchE1["10.72.1.192/28<br>(16 IPs)</br>"]
    BranchD1 --> BranchE2["10.72.1.208/28<br>(16 IPs)</br>"]
    
    %% Split Branch D2
    BranchD2 --> BranchE3["10.72.1.224/28<br>(16 IPs)</br>"]
    
    %% Split Branch E1
    BranchE1 --> BranchF1["10.72.1.192/29<br>(8 IPs)</br>"]
    BranchE1 --> BranchF2["10.72.1.200/29<br>(8 IPs)</br>"]
    
    %% Split BranchE2
    BranchE2 --> BranchF3["10.72.1.208/29<br>(8 IPs)</br>"]
    BranchE2 --> BranchF4["10.72.1.216/29<br>(8 IPs)</br>"]
    
	%% Split Branch E3
    BranchE3 --> BranchF5["10.72.1.224/29<br>(8 IPs)</br>"]
    BranchE3 --> BranchF6["10.72.1.232/29<br>(8 IPs)</br>"]
    
    %% Assignment F
		BranchF1 -.-> |Assigned| SubnnetA4("<b>Subnet A4 (Wilderland)</b><br>Khamul<br>10.72.1.192/29")
		BranchF2 -.-> |Assigned| SubnnetA5("<b>Subnet A5 (Rivendell)</b><br>Vilya + Narya<br>10.72.1.200/29")
    
    %% Split Branch F3
	BranchF3 --> BranchG1["10.72.1.208/30<br>(4 IPs)"]
	BranchF3 --> BranchG2["10.72.1.212/30<br>(4 IPs)"]
    
    %% Split Branch F4
	BranchF4 --> BranchG3["10.72.1.216/30<br>(4 IPs)"]
	BranchF4 --> BranchG4["10.72.1.220/30<br>(4 IPs)"]
    
    %% Split Branch F5
	BranchF5 --> BranchG5["10.72.1.224/30<br>(4 IPs)"]
	BranchF5 --> BranchG6["10.72.1.228/30<br>(4 IPs)"]
    
    %% Split Branch F6
	BranchF6 --> BranchG7["10.72.1.232/30<br>(4 IPs)"]
	BranchF6 --> BranchG8["10.72.1.236/30<br>(4 IPs)"]
    
	    %% Assignment G
	    BranchG1 -.-> |Assigned| SubnetA6("<b>Subnet A6 (Moria)</b><br>IronHills<br>10.72.1.208/30")
	    BranchG2 -.-> |Assigned| SubnetA7("<b>Subnet A7 (Pelargir)</b><br>Pelantir<br>10.72.1.212/30")
	    BranchG3 -.-> |Assigned| SubnetA8("<b>Subnet A8 (Ogiliath)</b><br>IronHills<br>10.72.1.216/30")
	    BranchG4 -.-> |Assigned| SubnetA9("<b>Subnet A9 (Osgiliath)</b><br>Rivendell<br>10.72.1.220/30")
	    BranchG5 -.-> |Assigned| SubnetA10("<b>Subnet A10 (Osgiliath)</b><br>Minastir<br>10.72.1.224/30")
	    BranchG6 -.-> |Assigned| SubnetA11("<b>Subnet A11 (Minastir)</b><br>Pelargir<br>10.72.1.228/30")
	    BranchG7 -.-> |Assigned| SubnetA12("<b>Subnet A12 (Pelargir)</b><br>AnduinBanks<br>10.72.1.232/30")
	    BranchG8 -.-> |Assigned| SubnetA13("<b>Subnet A13 (Moria)</b><br>Wilderland<br>10.72.1.236/30") 
```

![vlsm-tree](images/vlsm-tree.png)

## C. Initial Network Configuration

### 1. Osgiliath

```sh
# /etc/network/interfaces - Osgiliath
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet dhcp
    post-up sysctl -w net.ipv4.ip_forward=1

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
```

### 2. Moria

```sh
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
```

### 3. Wilderland

```sh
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
```

### 4. Rivendell

```sh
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
```

### 5. Minastir

```sh
# /etc/network/interfaces - Minastir
auto lo
iface lo inet loopback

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
```

### 6. Pelargir

```sh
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

```

### 7. AnduinBanks

```sh
# /etc/network/interfaces - AnduinBanks
auto lo
iface lo inet loopback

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
```

### 8. Vilya

```sh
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
```

### 9. Narya

```sh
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
```

### 10. IronHills

```sh
# /etc/network/interfaces - IronHills
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.210
	netmask 255.255.255.252
	gateway 10.72.1.209
    dns-nameservers 10.72.1.203
```

### 11. Palantir

```sh
# /etc/network/interfaces - Palantir
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.214
	netmask 255.255.255.252
	gateway 10.72.1.213
    dns-nameservers 10.72.1.203
```

### 12. Elendil 

```sh
# /etc/network/interfaces - Elendil
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.0.2
	netmask 255.255.255.0
	gateway 10.72.0.1
    dns-nameservers 10.72.1.203
```

### 13. Isildur

```sh
# /etc/network/interfaces - Isildur
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.0.50
	netmask 255.255.255.0
	gateway 10.72.0.1
    dns-nameservers 10.72.1.203
```

### 14. Gilgalad

```sh
# /etc/network/interfaces - Gilgalad
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.2
	netmask 255.255.255.128
	gateway 10.72.1.1
    dns-nameservers 10.72.1.203
```

### 15. Cirdan

```sh
# /etc/network/interfaces - Cirdan
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.50
	netmask 255.255.255.128
	gateway 10.72.1.1
    dns-nameservers 10.72.1.203
```

### 16. Durin

```sh
# /etc/network/interfaces - Durin
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.130
	netmask 255.255.255.192
	gateway 10.72.1.129
    dns-nameservers 10.72.1.203
```

### 17. Khamul

```sh
# /etc/network/interfaces - Khamul
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
	address 10.72.1.194
	netmask 255.255.255.248
	gateway 10.72.1.193
    dns-nameservers 10.72.1.203
```

## D. VLSM Routing Implementation

### 1. Osgiliath Main Router VLSM Routing

![vlsm-routing-osgiliath](images/vlsm-routing-osgiliath.png)

### 2. Ping Testing