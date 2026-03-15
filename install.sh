#!/bin/bash

set -e

echo "=== mihomo 安装脚本 ==="

# 检测网络接口
NETWORK_SERVICE="Wi-Fi"
if ! networksetup -listallnetworkservices | grep -q "Wi-Fi"; then
    echo "未找到 Wi-Fi 网络服务，请手动修改脚本中的 NETWORK_SERVICE"
    exit 1
fi

# 安装 mihomo
if ! command -v mihomo &> /dev/null; then
    echo "正在安装 mihomo..."
    brew install mihomo
else
    echo "mihomo 已安装"
fi

# 创建配置目录
mkdir -p ~/.config/mihomo

# 检查订阅链接
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f "$SCRIPT_DIR/subscription.txt" ] && [ -s "$SCRIPT_DIR/subscription.txt" ]; then
    echo "正在下载订阅配置..."
    SUB_URL=$(head -n 1 "$SCRIPT_DIR/subscription.txt")
    curl -sL "$SUB_URL" -o ~/.config/mihomo/config.yaml
    echo "配置已下载到 ~/.config/mihomo/config.yaml"
else
    echo "提示: 请将订阅链接写入 subscription.txt 后运行 ./update-sub.sh"
fi

# 添加快捷命令到 ~/.zshrc
ZSHRC_APPEND='
# mihomo 代理快捷命令
alias pon='\''brew services start mihomo && networksetup -setwebproxystate Wi-Fi on && networksetup -setsecurewebproxystate Wi-Fi on && networksetup -setsocksfirewallproxystate Wi-Fi on && echo "代理已开启"'\''
alias poff='\''networksetup -setwebproxystate Wi-Fi off && networksetup -setsecurewebproxystate Wi-Fi off && networksetup -setsocksfirewallproxystate Wi-Fi off && echo "系统代理已关闭"'\''
alias pstop='\''networksetup -setwebproxystate Wi-Fi off && networksetup -setsecurewebproxystate Wi-Fi off && networksetup -setsocksfirewallproxystate Wi-Fi off && brew services stop mihomo && echo "代理完全关闭"'\''
alias pstatus='\''brew services list | grep mihomo; echo ""; networksetup -getwebproxy Wi-Fi | grep "Enabled"; networksetup -getsecurewebproxy Wi-Fi | grep "Enabled"; networksetup -getsocksfirewallproxy Wi-Fi | grep "Enabled"'\'''

if ! grep -q "mihomo 代理快捷命令" ~/.zshrc 2>/dev/null; then
    echo "$ZSHRC_APPEND" >> ~/.zshrc
    echo "已添加快捷命令到 ~/.zshrc"
else
    echo "快捷命令已存在于 ~/.zshrc"
fi

echo ""
echo "=== 安装完成 ==="
echo "运行 'source ~/.zshrc' 使快捷命令生效"
echo "运行 'pon' 开启代理"