# [🚀观看我的哔哩哔哩视频](https://space.bilibili.com/3493277319825652)

# Claude Plugin Updater

Auto-update [compound-engineering-plugin](https://github.com/EveryInc/compound-engineering-plugin) and [gstack](https://github.com/garrytan/gstack) on a schedule via cron.

## Installation

```sh
git clone https://github.com/win4r/claude-plugin-updater.git
cd claude-plugin-updater
./install.sh
```

This installs a cron job that runs `git pull origin main` for both plugins every 3 days at 10:17 AM local time.

## What It Does

- Pulls the latest `main` branch for `compound-engineering-plugin` and `gstack`
- Logs all output to `~/.claude/update-plugins.log`

## Expected Plugin Paths

| Plugin | Path |
|--------|------|
| compound-engineering-plugin | `~/.claude/plugins/marketplaces/compound-engineering-plugin` |
| gstack | `~/gstack` |

## Uninstall

```sh
crontab -l | grep -v "update-plugins.sh" | crontab -
```
