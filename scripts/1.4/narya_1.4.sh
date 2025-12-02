#!/bin/bash


# 1. Bootstrap: Force Google DNS to ensure downloads work
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# 2. Install Bind9 (The package is still called 'bind9' even if service is 'named')
apt-get update
apt-get install bind9 bind9utils bind9-doc -y

# 3. FIX PERMISSIONS (Crucial for 'rndc.key: permission denied' error)
# Ensure the 'bind' user owns the directory
chown -R bind:bind /etc/bind
# Ensure the key is readable
if [ -f /etc/bind/rndc.key ]; then
    chmod 644 /etc/bind/rndc.key
fi

# 4. FIX CONFIGURATION (Disable IPv6 to prevent crashes)
cat > /etc/bind/named.conf.options <<EOF
options {
        directory "/var/cache/bind";

        # Forwarders: Send internet queries to Google
        forwarders {
                8.8.8.8;
                8.8.4.4;
        };

        # Allow anyone in the network to ask us
        allow-query { any; };

        # CRITICAL FIX: Disable IPv6 listening
        listen-on-v6 { none; };

        dnssec-validation auto;
        auth-nxdomain no;    # conform to RFC1035
};
EOF

# 5. Force IPv4 in Startup (Extra safety)
if [ -f /etc/default/bind9 ]; then
    sed -i 's/OPTIONS="-u bind"/OPTIONS="-u bind -4"/' /etc/default/bind9
fi

# 6. Restart Service (Using 'named' as requested)
service named restart

# 7. Verification
service named status

# 8. Final Step: Point Narya to itself
echo "nameserver 127.0.0.1" > /etc/resolv.conf

echo "Narya is now configured and running as 'named'"