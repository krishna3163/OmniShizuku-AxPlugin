# OmniShizuku-AxPlugin

Automated mirror & index of AxManager plugins from `https://www.magiskmodule.com/category/axmanager-plugin` for [OmniShizuku](https://github.com/krishna3163/OmniShizuku).

- `plugins.json` — Latest AxManager plugin catalog fetched by OmniShizuku (`Modules -> AxManager Plugins`).
- `sync_meta.json` — Timestamp, total count, newly discovered count, and rate-limit status of the last scan.
- `.github/workflows/daily-axplugin-scan.yml` — Daily automated scanner with HTTP 429/5xx exponential backoff and cooldown retries.
