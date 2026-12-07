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
请谨慎使用此类代码。

3. 确认报错发生阶段（防止在 diy-part2.sh 之前就中断）

你刚才贴出的错误发生在 Install feeds 这一步（它在 diy-part2.sh 之前执行）。为了确保 Install feeds 不会因为这几个包直接退出，请在 .github/workflows/build.yml 中找到 Install feeds 这一步，在 ./scripts/feeds install -a 前面加上删除指令（如下方所示）：
yaml
      - name: Install feeds
        run: |
          cd openwrt
          rm -rf feeds/packages/admin/bottom feeds/packages/lang/python/pymysql feeds/packages/lang/python/python-bcrypt feeds/packages/lang/python/python-cryptography feeds/packages/lang/python/python-maturin feeds/packages/lang/python/python-orjson feeds/packages/lang/python/python-rpds-py feeds/packages/lang/python/python-setuptools-rust feeds/packages/net/dufs feeds/packages/net/pdns-recursor feeds/packages/utils/fish
          ./scripts/feeds install -a
