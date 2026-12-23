#!/bin/bash
#
# diy-part1.sh —— 在 feeds update 之前执行
# 本工程的 feeds 源全部写在仓库根目录的 feeds.conf.default 里，
# workflow 会自动把它覆盖到 openwrt/feeds.conf.default，所以这里
# 只做一些「不能靠静态文件完成」的兜底与提示。
#

set -e

echo ">> [diy-part1] 当前 feeds.conf.default 内容:"
cat feeds.conf.default

# ------------------------------------------------------------------
# 2026-12-23 删除了原来的 helloworld 兜底块
#   （grep -q "helloworld" ... || echo 'src-git helloworld ...' >> feeds.conf.default）
# 2026-12-20 迁到 passwall 时已把 helloworld 从 feeds.conf.default 去掉，这个兜底
# 会让 1 月 1 日的编译又把整个 ssr+ feed 拉一遍（虽然 config 没选它、不进固件，
# 但为一个弃用源多拉一遍纯属风险）。删除后 feeds.conf.default 只有 4 个官方源。
# ------------------------------------------------------------------

# luci-app-adguardhome（AdGuard Home 的 LuCI 管理页，社区版）
# 这个仓库的 Makefile 在仓库根目录，是标准的「package 目录布局」——必须直接
# 放进源码树的 package/ 下让编译器看到，不能注册成 feed（feed 扫描只认子
# 目录里的包，根目录 Makefile 会被静默忽略，实测已踩过这个坑）。
# AGH 核心仍来自官方 packages 源的 net/adguardhome，这里只是 LuCI 界面。
# 中文界面已内置在包里（安装时由 po2lmo 现场编译 zh-cn 翻译），无需 i18n 包。
if [ ! -d package/luci-app-adguardhome ]; then
  git clone --depth 1 https://github.com/rufengsuixing/luci-app-adguardhome package/luci-app-adguardhome
fi

echo ">> [diy-part1] feeds 确认完毕"
