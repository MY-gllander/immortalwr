#!/bin/bash
set -e
rm -rf files

# 清理 feeds 中缺少 Rust 环境会报错的无关软件包
rm -rf feeds/packages/admin/bottom \
       feeds/packages/lang/python/pymysql \
       feeds/packages/lang/python/python-bcrypt \
       feeds/packages/lang/python/python-cryptography \
       feeds/packages/lang/python/python-maturin \
       feeds/packages/lang/python/python-orjson \
       feeds/packages/lang/python/python-rpds-py \
       feeds/packages/lang/python/python-setuptools-rust \
       feeds/packages/net/dufs \
       feeds/packages/net/pdns-recursor \
       feeds/packages/utils/fish

# 解除 iStore 在新版固件下对旧版 opkg 的硬性依赖限制
ISTORE_MK="feeds/istore/luci/luci-app-store/Makefile"
if [ -f "$ISTORE_MK" ]; then
    sed -i 's/+opkg//g' "$ISTORE_MK"
    sed -i 's/+luci-lib-ipkg//g' "$ISTORE_MK"
fi

# 设置默认中文语言
LUCI_CFG="feeds/luci/modules/luci-base/root/etc/config/luci"
if [ -f "$LUCI_CFG" ]; then
    sed -i "s/option lang 'auto'/option lang 'zh_cn'/" "$LUCI_CFG"
fi

# 适配京东云 RE-SS-01 刷机包格式
MK="target/linux/qualcommax/image/ipq60xx.mk"
if [ -f "$MK" ]; then
    python3 "$(cd "$(dirname "$0")" && pwd)/scripts/patch-factory-recipe.py" "$MK"
fi

echo "diy-part2 done"
