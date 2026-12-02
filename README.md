# Antigravity v2rayN 启动器

**简体中文** · [English](README.en.md)

![Antigravity 显示 Error Loading Models，刷新 Google OAuth 令牌时连接超时](docs/error-loading-models.png)

Windows 上用于启动 Google Antigravity 的批处理脚本。如果 Antigravity 打开后提示 **Error Loading Models**，日志里又有访问 `oauth2.googleapis.com/token` 时的 `dial tcp ...:443` 超时，可以试试让它从启动时就继承本地代理设置。

## 怎么用

1. 打开 v2rayN，确认本地 HTTP 代理监听在 `127.0.0.1:10808`。
2. 完全退出 Antigravity。
3. 下载仓库中的 [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd)，双击运行。
4. 打开模型列表，新建一个对话，确认回复能完整输出。

脚本默认查找 `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`。如果你的安装路径或代理端口不同，右键编辑脚本，替换其中对应的路径或端口。

## 脚本做了什么

它先通过本地代理测试能否连上 Google OAuth 端点，再给 Antigravity 主进程及其子进程传入代理环境变量，同时为 Chromium 指定同一个代理。localhost 和回环地址保留直连。脚本只设置本次进程的代理，Windows 系统代理和 Antigravity 用户数据保持原样。

本机验证环境为 Windows 11、Antigravity 2.36.0 和 v2rayN 7.25.6。已验证模型列表和对话回复。项目以 MIT 许可证开源，由个人维护。
