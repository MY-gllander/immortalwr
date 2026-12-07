#!/bin/bash
set -e

echo "Loading custom feeds..."
if [ -f "$GITHUB_WORKSPACE/custom-feeds.conf" ]; then
  echo "" >> feeds.conf.default
  cat "$GITHUB_WORKSPACE/custom-feeds.conf" >> feeds.conf.default
fi

./scripts/feeds update -a
./scripts/feeds install -a
./scripts/feeds install -d y -f -p istore luci-app-store
