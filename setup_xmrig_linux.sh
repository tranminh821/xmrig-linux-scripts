#!/bin/bash

# XMRig Linux Setup and Run Script
# Converted from Windows PowerShell commands

set -e  # Exit on any error

echo "=== XMRig Linux Setup ==="

# Create downloads directory and go there
mkdir -p ~/downloads
cd ~/downloads

# Download XMRig for Linux
echo "Downloading XMRig for Linux..."
wget https://github.com/xmrig/xmrig/releases/download/v6.24.0/xmrig-6.24.0-linux-x64.tar.gz -O xmrig-linux.tar.gz

# Extract
echo "Extracting XMRig..."
tar -xzf xmrig-linux.tar.gz

# Go to extracted directory
cd xmrig-6.24.0

# Make xmrig executable
chmod +x xmrig

# Create run script with the same configuration as Windows
cat > run.sh << 'EOF'
#!/bin/bash

# Example shell script for mining Monero at a pool
#
# Format:
#	./xmrig -o <pool address>:<pool port> -u <pool username/wallet> -p <pool password>
#
# Fields:
#	pool address		The host name of the pool stratum or its IP address, for example pool.hashvault.pro
#	pool port 		The port of the pool's stratum to connect to, for example 3333. Check your pool's getting started page.
#	pool username/wallet 	For most pools, this is the wallet address you want to mine to. Some pools require a username
#	pool password 		For most pools this can be just 'x'. For pools using usernames, you may need to provide a password as configured on the pool.
#
# List of Monero mining pools:
#	https://miningpoolstats.stream/monero
#
# Choose pools outside of top 5 to help Monero network be more decentralized!
# Smaller pools also often have smaller fees/payout limits.

# Change to script directory
cd "$(dirname "$0")"

# Run XMRig with the same parameters as Windows version
./xmrig -o pool.hashvault.pro:3333 -u 45Qv1WJGUbwFYS8fM1ak5BKjXAh9f6PywNDKSGgVK9LpC34v38XEiERVDCPtmssavGSHuJeJvArvYTHhZ3ohvr5J7A9H4FA -p cputran2 -t 10

# Pause equivalent for Linux
echo "Press any key to continue..."
read -n 1 -s
EOF

# Make run script executable
chmod +x run.sh

echo "=== Setup Complete ==="
echo "XMRig has been downloaded and configured."
echo "To run the miner, execute:"
echo "  cd ~/downloads/xmrig-6.24.0"
echo "  ./run.sh"
echo ""
echo "Or run directly:"
echo "  cd ~/downloads/xmrig-6.24.0"
echo "  ./xmrig -o pool.hashvault.pro:3333 -u 45Qv1WJGUbwFYS8fM1ak5BKjXAh9f6PywNDKSGgVK9LpC34v38XEiERVDCPtmssavGSHuJeJvArvYTHhZ3ohvr5J7A9H4FA -p cputran2 -t 10"

# Clean up
rm ../xmrig-linux.tar.gz

echo "Setup script completed successfully!"
