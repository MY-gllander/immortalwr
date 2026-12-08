#!/bin/bash
set -e
rm -rf files
rm -rf feeds/packages/devel/gn
rm -rf feeds/passwall_packages/naiveproxy
rm -rf feeds/packages/libs/libcronet
rm -rf feeds/packages/net/sing-box feeds/packages/net/xray-core feeds/packages/net/hysteria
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

# 彻底解除 iStore 在新版固件(apk架构)下的依赖限制
find feeds/istore -name "Makefile" -exec sed -i \
    -e 's/@!USE_APK//g' \
    -e 's/+@PACKAGE_opkg//g' \
    -e 's/+opkg//g' \
    -e 's/+luci-lib-ipkg//g' \
    {} + 2>/dev/null || true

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
