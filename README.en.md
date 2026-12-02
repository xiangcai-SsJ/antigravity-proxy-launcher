# Antigravity Proxy Launcher

[简体中文](README.md) · **English**

![Antigravity showing Error Loading Models after a connection timeout while refreshing its Google OAuth token](docs/error-loading-models.png)

If Antigravity shows **Error Loading Models** and the logs show a `dial tcp ...:443` timeout for `oauth2.googleapis.com/token`, this launcher passes proxy settings to the desktop app and its background processes at startup. It works with an installed [Antigravity desktop app](https://antigravity.google/download) on Windows, macOS, and Linux.

## How to use it

1. Start your proxy client and confirm its local HTTP or mixed proxy port. The default is `http://127.0.0.1:10808`. Any client that provides a local HTTP proxy can be used.
2. Quit Antigravity completely, including any instance running in the background.
3. Follow the instructions for your operating system.

| Operating system | How to launch |
| --- | --- |
| Windows | Download and double-click [Antigravity - v2rayN.cmd](Antigravity%20-%20v2rayN.cmd). It looks for `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe` by default. Edit the corresponding values if your install path or proxy port differs. |
| macOS | Download [launch-antigravity.sh](launch-antigravity.sh), open a terminal in the download folder, and run `sh ./launch-antigravity.sh`. The launcher searches the system and user Applications folders. |
| Linux | Download the same [launch-antigravity.sh](launch-antigravity.sh), install `curl`, then run `sh ./launch-antigravity.sh`. The launcher looks for the desktop executable on `PATH` and in `/opt/antigravity`. |

On macOS and Linux, you can specify the proxy address or desktop executable when running the launcher. Replace the example values with yours.

```sh
ANTIGRAVITY_PROXY=http://127.0.0.1:7890 sh ./launch-antigravity.sh
ANTIGRAVITY_BIN="/path/to/antigravity" sh ./launch-antigravity.sh
```

After launch, open the model list and send a message to check that the response finishes. The connection test checks reachability of the Google OAuth endpoint. Antigravity handles authentication and model requests. Proxy settings apply to the launched processes, loopback traffic connects directly, and system settings and user data stay as they are.

## Verification

The model list and replies were verified on Windows 11 with Antigravity 2.36.0 and v2rayN 7.25.6. The macOS and Linux launcher was tested with simulated commands. Sign-in and replies on those desktop platforms still need to be verified on real installations.

[MIT License](LICENSE)
