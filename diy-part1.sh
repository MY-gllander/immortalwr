#!/bin/bash
set -e

GH="https://github.com"
PW_PKG="Openwrt-Passwall/openwrt-passwall-packages.git;main"
PW_APP="Openwrt-Passwall/openwrt-passwall.git;main"
IS_APP="linkease/istore.git;main"

echo "src-git passwall_packages ${GH}/${PW_PKG}" >> feeds.conf.default
echo "src-git passwall ${GH}/${PW_APP}" >> feeds.conf.default
echo "src-git istore ${GH}/${IS_APP}" >> feeds.conf.default
