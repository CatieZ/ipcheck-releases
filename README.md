# ipcheck-releases

`ipcheck` 的预编译二进制发布仓库。源码仓库是私有的，这里只放二进制和安装脚本。

## Debian / Ubuntu 一键安装

先下载安装脚本，检查后再运行：

```bash
curl -fsSL https://raw.githubusercontent.com/CatieZ/ipcheck-releases/main/install.sh -o /tmp/ipcheck-install.sh
less /tmp/ipcheck-install.sh
sudo bash /tmp/ipcheck-install.sh
```

root 用户安装到 `/usr/local/bin/ipcheck`；普通用户安装到 `~/.local/bin/ipcheck`。

如果不想用 root：

```bash
bash /tmp/ipcheck-install.sh
```

不放心 `curl | bash` 的话，上面的写法已经先落盘、可检查，没有直接执行远程内容。

## 手动下载

打开 Releases：

https://github.com/CatieZ/ipcheck-releases/releases

按架构选择：

| 文件 | 平台 |
|---|---|
| `ipcheck-windows-amd64.exe` | Windows x64 |
| `ipcheck-windows-arm64.exe` | Windows ARM64 |
| `ipcheck-linux-amd64` | Linux x64 |
| `ipcheck-linux-arm64` | Linux ARM64 |
| `ipcheck-darwin-amd64` | macOS Intel |
| `ipcheck-darwin-arm64` | macOS Apple Silicon |
| `ipcheck-freebsd-amd64` | FreeBSD x64 |

`SHA256SUMS` 包含全部二进制的校验值：

```bash
sha256sum -c SHA256SUMS --ignore-missing
```

## 使用

```bash
ipcheck
ipcheck -json -allow-http
ipcheck -family 6 -target 2606:4700:4700::1111
ipcheck -skip trace
```

`-allow-http` 默认关闭；只有显式开启后才使用仅提供 HTTP 的 ip-api 匿名标记。设置 `IPAPI_IS_KEY` 可启用 ipapi.is 检测。

## 说明

- 这里不包含源码，源码仓库保持私有。
- 二进制由源码仓库的 Release 构建并上传。
- Debian 上的路由追踪使用普通 UDP socket，不需要 root。
