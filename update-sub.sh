#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SUB_FILE="$SCRIPT_DIR/subscription.txt"
CONFIG_DIR="$HOME/.config/mihomo"

if [ ! -f "$SUB_FILE" ] || [ ! -s "$SUB_FILE" ]; then
    echo "错误: subscription.txt 为空或不存在"
    echo "请将订阅链接写入 $SUB_FILE"
    exit 1
fi

mkdir -p "$CONFIG_DIR"

echo "正在下载订阅配置..."
SUB_URL=$(head -n 1 "$SUB_FILE")

# 备份旧配置
if [ -f "$CONFIG_DIR/config.yaml" ]; then
    BACKUP_NAME="config.yaml.bak.$(date +%Y%m%d%H%M%S)"
    cp "$CONFIG_DIR/config.yaml" "$CONFIG_DIR/$BACKUP_NAME"
    echo "已备份旧配置: $BACKUP_NAME"
fi

# 下载新配置
curl -sL "$SUB_URL" -o "$CONFIG_DIR/config.yaml"
echo "配置已更新: $CONFIG_DIR/config.yaml"

# 重启 mihomo 服务
if brew services list | grep -q "mihomo.*started"; then
    echo "正在重启 mihomo 服务..."
    brew services restart mihomo
    echo "mihomo 已重启"
fi

echo "完成"