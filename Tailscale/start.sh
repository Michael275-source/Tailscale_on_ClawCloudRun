#!/bin/sh

# Start the Tailscale daemon in userspace networking mode
# The `--tun=userspace-networking` flag is necessary because container platforms
# like ClawCloudRun don't provide the typical /dev/net/tun device.
/usr/local/bin/tailscaled --tun=userspace-networking --socks5-server=localhost:1055 &

# Bring up the Tailscale connection using the auth key from an environment variable
# and assign a hostname to the container.
/usr/local/bin/tailscale up --auth-key=${TAILSCALE_AUTHKEY} --hostname=clawcloudrun-app &

echo "Tailscale started!"

# Wait a few seconds for Tailscale to connect
sleep 5

# Start your application, routing its traffic through the Tailscale SOCKS5 proxy
# Replace `/app/my-app` with the path to your actual application's executable
ALL_PROXY=socks5://localhost:1055/ /app/my-app