# mihomo-setup

一键部署 mihomo 代理方案。

## 安装

```bash
./install.sh
```

## 更新订阅

1. 编辑 `subscription.txt`，填入你的订阅链接
2. 运行：
```bash
./update-sub.sh
```

## 快捷命令

| 命令 | 作用 |
|------|------|
| `pon` | 开启代理（启动 mihomo + 开启系统代理） |
| `poff` | 关闭系统代理（mihomo 继续运行） |
| `pstop` | 完全关闭（系统代理 + 停止 mihomo 服务） |
| `pstatus` | 查看代理状态 |

## 端口

- HTTP/HTTPS 代理: `127.0.0.1:7890`
- SOCKS5 代理: `127.0.0.1:7891`
- 控制面板: `127.0.0.1:9090/ui`

## 文件

```
mihomo-setup/
├── README.md
├── install.sh          # 安装脚本
├── update-sub.sh       # 更新订阅
├── subscription.txt    # 订阅链接（不提交）
└── .gitignore
```