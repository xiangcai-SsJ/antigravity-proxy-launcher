#!/bin/sh
set -eu

proxy=${ANTIGRAVITY_PROXY:-http://127.0.0.1:10808}
case "$proxy" in
    http://?*) ;;
    *) printf '%s\n' 'Set ANTIGRAVITY_PROXY to an HTTP proxy URL, such as http://127.0.0.1:10808.' >&2; exit 1 ;;
esac

app=${ANTIGRAVITY_BIN:-}
case "$(uname -s)" in
    Darwin)
        if [ -z "$app" ]; then
            for directory in /Applications "$HOME/Applications"; do
                for name in Antigravity 'Google Antigravity'; do
                    bundle="$directory/$name.app"
                    plist="$bundle/Contents/Info.plist"
                    [ -f "$plist" ] || continue
                    executable=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$plist" 2>/dev/null) || continue
                    if [ -x "$bundle/Contents/MacOS/$executable" ]; then
                        app="$bundle/Contents/MacOS/$executable"
                        break 2
                    fi
                done
            done
        fi
        ;;
    Linux)
        if [ -z "$app" ]; then
            app=$(command -v antigravity || true)
            if [ -z "$app" ] && [ -x /opt/antigravity/antigravity ]; then
                app=/opt/antigravity/antigravity
            fi
        fi
        ;;
    *)
        printf '%s\n' 'Use this script on macOS or Linux. On Windows, use Antigravity - v2rayN.cmd.' >&2
        exit 1
        ;;
esac

if [ -z "$app" ] || [ ! -f "$app" ] || [ ! -x "$app" ]; then
    printf '%s\n' 'Antigravity was not found. Set ANTIGRAVITY_BIN to the full path of its desktop executable.' >&2
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    printf '%s\n' 'Install curl and run this launcher again.' >&2
    exit 1
fi

if ! curl -q --silent --show-error --proxy "$proxy" --noproxy '' --max-time 8 \
    --output /dev/null https://oauth2.googleapis.com/token; then
    printf '%s\n' 'Cannot reach Google OAuth through the configured HTTP proxy.' >&2
    exit 1
fi

export HTTP_PROXY="$proxy" HTTPS_PROXY="$proxy" ALL_PROXY="$proxy"
export http_proxy="$proxy" https_proxy="$proxy" all_proxy="$proxy"
export NO_PROXY='localhost,127.0.0.1,::1' no_proxy='localhost,127.0.0.1,::1'
exec "$app" "--proxy-server=$proxy" "$@"
