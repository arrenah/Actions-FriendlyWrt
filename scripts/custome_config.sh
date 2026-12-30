#!/bin/bash

sed -i -e '/CONFIG_MAKE_TOOLCHAIN=y/d' configs/rockchip/01-nanopi
sed -i -e 's/CONFIG_IB=y/# CONFIG_IB is not set/g' configs/rockchip/01-nanopi
sed -i -e 's/CONFIG_SDK=y/# CONFIG_SDK is not set/g' configs/rockchip/01-nanopi

# 进入 OpenWrt 源码根目录
cd friendlywrt

# 引入 helloworld 软件源 (包含最新 SSR+ 与 xray-core)
echo "src-git helloworld https://github.com/fw876/helloworld.git" >> feeds.conf.default

# 更新并安装 feed
./scripts/feeds update helloworld
./scripts/feeds install -a -p helloworld
