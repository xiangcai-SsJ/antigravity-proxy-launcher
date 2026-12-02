# Antigravity 代理启动器

**简体中文** · [English](README.en.md)

![Antigravity 显示 Error Loading Models，刷新 Google OAuth 令牌时连接超时](docs/error-loading-models.png)

如果 Antigravity 显示 **Error Loading Models**，日志里有访问 `oauth2.googleapis.com/token` 时的 `dial tcp ...:443` 超时，可以用这个启动器让桌面应用和后台进程在启动时继承代理。适用于 Windows、macOS 和 Linux 上已安装的 [Antigravity 桌面端](https://antigravity.google/download)。

## 怎么用

1. 启动你的代理客户端，确认它已经开放 HTTP 或混合代理端口。脚本默认使用 `http://127.0.0.1:10808`，也可以使用其他提供本地 HTTP 代理的客户端。
2. 完全退出 Antigravity，包括仍在后台运行的实例。
3. 按系统选择启动方式。

| 系统 | 启动方式 |
| --- | --- |
| Windows | 下载 [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd)，双击运行。默认查找 `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`。安装位置或代理端口不同时，编辑脚本中对应的值。 |
| macOS | 下载 [launch-antigravity.sh](launch-antigravity.sh)，在下载目录打开终端，运行 `sh ./launch-antigravity.sh`。脚本会在系统和用户的 Applications 目录查找应用。 |
| Linux | 下载同一个 [launch-antigravity.sh](launch-antigravity.sh)，安装 `curl` 后运行 `sh ./launch-antigravity.sh`。脚本会从 `PATH` 和 `/opt/antigravity` 查找桌面可执行文件。 |

macOS 和 Linux 可以在启动时指定代理地址和桌面程序路径。以下示例中的地址和路径请换成你的实际值。

```sh
ANTIGRAVITY_PROXY=http://127.0.0.1:7890 sh ./launch-antigravity.sh
ANTIGRAVITY_BIN="/path/to/antigravity" sh ./launch-antigravity.sh
```

启动后打开模型列表，再发一条消息，确认回复完整输出。代理连通性检查只验证 Google OAuth 端点可达，实际登录和模型调用由 Antigravity 完成。代理只作用于本次启动的进程，回环地址仍直连，系统代理和用户数据保持原样。

## 验证范围

Windows 11、Antigravity 2.36.0 和 v2rayN 7.25.6 已在真实桌面环境验证模型列表和回复。macOS 和 Linux 的启动脚本通过了模拟检查，实际桌面端的登录和模型回复有待实机验证。

[MIT 许可证](LICENSE)
