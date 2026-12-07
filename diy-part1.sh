#!/bin/bash
set -e

echo "Adding PassWall and iStore feeds..."
cat << 'EOF' >> feeds.conf.default
src-git passwall_packages https://github.com
src-git passwall https://github.com
src-git istore https://github.com
EOF
