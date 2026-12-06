#!/usr/bin/env bash
# Breaks CNI on one worker node. Don't read this before doing Task 4!
set -euo pipefail

NODE="ckne-lab01-worker2"

docker exec "$NODE" sh -c 'mkdir -p /root/.hidden && mv /etc/cni/net.d/* /root/.hidden/ 2>/dev/null || true'
docker exec "$NODE" sh -c 'systemctl restart kubelet'

echo "Something broke on one node. Good luck!"
