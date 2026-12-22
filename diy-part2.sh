#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate
# 注入 SONIC FULLCONE (Fullcone NAT) 补丁与 LuCI 界面
# rm -f package/network/config/firewall4/patches/*fullcone*.patch
# curl -fsSL https://raw.githubusercontent.com/mufeng05/openwrt-sonic-fullcone/master/add_sonic_fullcone.sh | bash
#!/bin/bash
set -e

# 删除 ImmortalWrt 自带的旧版 LuCI Fullcone 界面补丁
rm -f feeds/luci/applications/luci-app-firewall/patches/*nft-fullcone*.patch
rm -f feeds/luci/applications/luci-app-firewall/patches/*fullcone6*.patch

# ... 后续再执行你原有的 SONiC Fullcone 注入命令 ...

echo "=== 步骤1: 移除 ImmortalWrt 自带的旧版 fullcone 补丁 ==="
rm -f package/network/config/firewall4/patches/*fullcone*.patch
rm -f package/network/config/firewall/patches/*fullcone*.patch

echo "=== 步骤2: 解除 Makefile 中的 fullcone 内核依赖 ==="
sed -i '/fullconenat/d' package/network/config/firewall4/Makefile
sed -i '/fullconenat/d' package/network/config/firewall/Makefile

echo "=== 步骤3: 注入 SONiC Fullcone 补丁 ==="
curl -fsSL https://raw.githubusercontent.com/mufeng05/openwrt-sonic-fullcone/master/add_sonic_fullcone.sh -o /tmp/add_sonic_fullcone.sh
bash /tmp/add_sonic_fullcone.sh

echo "=== SONiC Fullcone 注入完成 ==="
