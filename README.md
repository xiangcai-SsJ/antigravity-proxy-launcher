# Antigravity 代理启动器

**简体中文** · [English](README.en.md)

通过本地 HTTP 代理启动 Google Antigravity，解决 Google OAuth 连接超时引起的 **Error Loading Models**。提供 Windows、macOS 和 Linux 启动方式。

![Antigravity 显示 Error Loading Models，连接 Google OAuth 时超时](docs/error-loading-models.png)

## 快速开始

先启动你的代理客户端，在客户端设置里查看实际的 HTTP 或混合代理地址。启动器预填的是 `http://127.0.0.1:10808`。如果你的端口不同，先按下文修改再启动。可以用 v2rayN 或其他提供本地 HTTP 代理的客户端。完全退出已安装的 [Antigravity 桌面端](https://antigravity.google/download)，再按系统启动。

| 系统 | 下载 | 启动 |
| --- | --- | --- |
| Windows | [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd) | 下载后双击运行。 |
| macOS / Linux | [launch-antigravity.sh](launch-antigravity.sh) | 在下载目录运行 `sh ./launch-antigravity.sh`，需要 `curl`。 |

启动后，打开模型列表并发一条消息。模型列表能加载、回复能完整输出，就说明这次测试通过。

## 自定义代理或安装路径

Windows 默认查找 `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`。如果安装路径或代理端口不同，编辑 `.cmd` 中对应的值。

macOS 脚本会搜索系统和用户的 Applications 目录。Linux 脚本会搜索 `PATH` 和 `/opt/antigravity`。如需指定自定义地址或路径，把下面的示例值换成你的实际值。

```sh
ANTIGRAVITY_PROXY=http://127.0.0.1:7890 sh ./launch-antigravity.sh
ANTIGRAVITY_BIN="/path/to/antigravity" sh ./launch-antigravity.sh
```

启动器先检查 Google OAuth 端点能否通过代理访问，再把代理地址传给 Antigravity 桌面端及其后台进程。设置仅对这次启动生效，系统代理和用户数据保持原样。

## 验证结果

**已执行的检查全部通过。**

- **Windows 11 · 桌面实测通过**：使用 Antigravity 2.36.0 和 v2rayN 7.25.6，打开模型列表并收到完整回复。
- **macOS / Linux · 启动脚本模拟测试通过**：验证了代理参数传递和错误处理。桌面端登录与模型回复尚待实机验证。

[MIT 许可证](LICENSE)
