# Where it keeps things

| What | Linux | Windows | macOS |
|---|---|---|---|
| Settings, and the last seven of earlier | `~/.config/zephon` | `%APPDATA%\Zephon` | `~/Library/Application Support/Zephon` |
| Library, passwords and tokens | `~/.local/share/zephon` | `%APPDATA%\Zephon` | `~/Library/Application Support/Zephon` |
| Kept songs and pictures, can be deleted | `~/.cache/zephon` | `%LOCALAPPDATA%\Zephon` | `~/Library/Caches/Zephon` |

In the Flatpak these are `config`, `data` and `cache` in `~/.var/app/app.zephon.player`,
each with `zephon` in it.

## Before you share your settings

A password in the address of a proxy is in those files too, so leave them out. The programs that Zephon
starts are told it as well. If what the settings name as the proxy is no address, Zephon asks nothing of
the internet until you put it right under Settings, Desktop, and start it again.

## Somewhere else

`ZEPHON_HOME=/some/folder` puts all of it there, for a try.
