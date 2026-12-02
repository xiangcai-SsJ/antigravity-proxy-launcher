# Antigravity Proxy Launcher

[简体中文](README.md) · **English**

Launch Google Antigravity through a local HTTP proxy to resolve **Error Loading Models** caused by a Google OAuth connection timeout. Launchers are available for Windows, macOS, and Linux.

![Antigravity showing Error Loading Models after a Google OAuth connection timeout](docs/error-loading-models.png)

## Quick start

Start your proxy client and find its HTTP or mixed proxy address in its settings. The launcher is preconfigured for `http://127.0.0.1:10808`. If your port differs, follow the custom proxy instructions below before launching. You can use v2rayN or any client that provides a local HTTP proxy. Quit the installed [Antigravity desktop app](https://antigravity.google/download) completely, then follow the steps for your operating system.

| System | Download | Launch |
| --- | --- | --- |
| Windows | [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd) | Download and double-click the file. |
| macOS / Linux | [launch-antigravity.sh](launch-antigravity.sh) | Run `sh ./launch-antigravity.sh` from the download folder. Requires `curl`. |

After launch, open the model list and send a message. Check that the list loads and the reply finishes.

## Custom proxy or install path

On Windows, the launcher looks for `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`. If the install path or proxy port differs, edit the corresponding values in the `.cmd` file.

On macOS, the launcher searches the system and user Applications folders. On Linux, it searches `PATH` and `/opt/antigravity`. Replace the example values below with your proxy address or the full path to the desktop executable.

```sh
ANTIGRAVITY_PROXY=http://127.0.0.1:7890 sh ./launch-antigravity.sh
ANTIGRAVITY_BIN="/path/to/antigravity" sh ./launch-antigravity.sh
```

The launcher checks whether the Google OAuth endpoint is reachable through the proxy, then passes the proxy settings to the Antigravity desktop app and its background processes. The settings apply to that launch. System proxy settings and user data stay as they are.

## Verification results

**All checks performed passed.**

- **Windows 11 · Desktop test passed:** The model list loaded and a full reply completed with Antigravity 2.36.0 and v2rayN 7.25.6.
- **macOS / Linux · Simulated launcher tests passed:** The checks covered proxy arguments and error handling. Desktop sign-in and model replies still need to be verified on real installations.

[MIT License](LICENSE)
