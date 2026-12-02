# Antigravity v2rayN Launcher

[简体中文](README.md) · **English**

![Antigravity showing Error Loading Models after a connection timeout while refreshing its Google OAuth token](docs/error-loading-models.png)

A Windows batch script for launching Google Antigravity through a local v2rayN proxy. If Antigravity shows **Error Loading Models** and the logs show a `dial tcp ...:443` timeout for `oauth2.googleapis.com/token`, use the launcher to pass the proxy settings to Antigravity at startup.

## How to use it

1. Start v2rayN and make sure its local HTTP proxy is listening on `127.0.0.1:10808`.
2. Quit Antigravity completely.
3. Download [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd) and double-click it.
4. Open the model list, start a new chat, and check that the reply finishes.

The script looks for `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe` by default. If your installation path or proxy port differs, edit the corresponding values in the script.

## What the script does

The script checks whether the Google OAuth endpoint is reachable through the local proxy. It then passes proxy environment variables to Antigravity and its child processes and configures Chromium to use the same proxy. Localhost and loopback addresses connect directly. The settings apply to the launched processes. Your Windows system proxy and Antigravity user data stay as they are.

The model list and chat replies were verified on Windows 11 with Antigravity 2.36.0 and v2rayN 7.25.6. This is an independently maintained project under the [MIT License](LICENSE).
