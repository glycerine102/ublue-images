#!/bin/bash
set -oue pipefail

log() { echo "=== $* ==="; }

log "Configure netbird repo"
cat > /etc/yum.repos.d/netbird.repo <<'EOF'
[netbird]
name=netbird
baseurl=https://pkgs.netbird.io/yum/
enabled=1
gpgcheck=1
gpgkey=https://pkgs.netbird.io/yum/repodata/repomd.xml.key
repo_gpgcheck=1
EOF

log "Install netbird package"
dnf install -y --setopt=tsflags=noscripts netbird

log "Ensure directories exist"
mkdir -p /var/log/netbird /var/run/netbird
