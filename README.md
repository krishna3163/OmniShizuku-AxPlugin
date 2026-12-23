# OmniShizuku-AxPlugin

[![Awesome](https://cdn.jsdelivr.net/gh/sindresorhus/awesome@d7305f38d29fed78fa85652e3a63e154dd8e8829/media/badge.svg)](https://github.com/sindresorhus/awesome)
[![License](https://img.shields.io/github/license/krishna3163/OmniShizuku-AxPlugin?style=flat-square)](https://github.com/krishna3163/OmniShizuku-AxPlugin/blob/main/LICENSE)
[![Plugins Audited](https://img.shields.io/badge/audited-565%20%2F%20565-brightgreen?style=flat-square)](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible)

A curated collection of AxManager and OmniShizuku plugins for non-rooted Android devices using Shizuku/ADB shell privileges. All **565 folders** under `plugins/` have been audited, and safe, cleaned, reversible builds live under [`compatible/`](compatible/).

> [!NOTE]
> Prefer modules under [`compatible/`](compatible/) whenever available — original archives under [`plugins/`](plugins/) are unverified third-party files kept only for archival reference.

--------------------

## Table of contents

- [Compatible plugins (`compatible/`)](#compatible-plugins)
  - [FPS & game modes](#compat-fps-game)
  - [Graphics & renderers](#compat-graphics)
  - [Performance & system tweaks](#compat-perf)
  - [Network & DNS](#compat-network)
  - [Utilities & Shizuku helpers](#compat-utilities)
- [Plugin catalog (`plugins/` — 565 folders)](#plugin-catalog)
  - [FPS boosters & game modes](#fps-game) (106)
  - [Graphics, renderers & display](#graphics-display) (48)
  - [Performance & CPU/RAM tweaks](#perf-cpu-ram) (152)
  - [Battery, charging & thermal](#battery-thermal) (18)
  - [Network, DNS & connectivity](#network-dns) (5)
  - [System tools, audio & utilities](#system-tools) (79)
  - [Other plugins & resources](#other) (157)
- [Building installable zips](#building-installable-zips)
- [Annotations](#annotations)
- [Safety & disclaimer](#safety--disclaimer)
- [Contributing](#contributing)
- [License](#license)

--------------------

## Compatible plugins (`compatible/`)

Cleaned, unobfuscated POSIX `#!/system/bin/sh` modules with unique ASCII `id`, integer `versionCode`, LF line endings, `sh -n` validation, and backup/restore rollback. For the complete Batches 1–34 audit table, see [`compatible/README.md`](compatible/README.md). For Batches 35–46 (Draft PRs #8–#18), see [`compatible/AUDIT_BATCHES_35_46.md`](compatible/AUDIT_BATCHES_35_46.md).

<a id="compat-fps-game"></a>
### FPS & game modes

* [codm-booster-light](compatible/codm-booster-light) - Safe CODM Garena `game_overlay` (`mode=2, 0.85x, 120 FPS`) and `0.5x` animation toggle with full backup/restore `non-root` `rollback`
* [lowtexyih-codm-62](compatible/lowtexyih-codm-62) - Cleaned Call of Duty: Mobile performance overlay with backup/restore `non-root` `rollback`
* [mlbb-game-overlay](compatible/mlbb-game-overlay) - Consolidated MLBB `90fps -> 120fps -> off` `game_overlay` toggle replacing 36 KB fake `device_config` keys `non-root` `rollback`
* [renz-fps-force](compatible/renz-fps-force) - Fixed malformed version metadata and broken uninstall script; safe `60 -> 90 -> 120 -> default` refresh-rate toggle `non-root` `rollback`

<a id="compat-graphics"></a>
### Graphics & renderers

* [lowtexyih-lite-skiagl](compatible/lowtexyih-lite-skiagl) - Safe SkiaGL HWUI/RenderEngine backend toggle with rollback `non-root` `rollback`
* [lowtexyih-lite-skiavk](compatible/lowtexyih-lite-skiavk) - Safe SkiaVK Vulkan HWUI/RenderEngine backend toggle with rollback `non-root` `rollback`
* [sfrevert-redvel](compatible/sfrevert-redvel) - Per-key backup and one-tap restore for 17 SurfaceFlinger debug duration/offset properties `non-root` `rollback`
* [skiagl-renderer-kzyoo](compatible/skiagl-renderer-kzyoo) - Cleaned SkiaGL backend setter with destructive force-stop-all-apps loop and screen-lock keyevent removed `MIT` `non-root`
* [skiavk-renderer-kzyoo](compatible/skiavk-renderer-kzyoo) - Cleaned SkiaVK Vulkan backend setter with destructive force-stop-all-apps loop and screen-lock keyevent removed `MIT` `non-root`
* [winscale-compat](compatible/winscale-compat) - Pure-POSIX `100% -> 85% -> 75% -> reset` display downscaler via `wm size` and `wm density` (no `bc` dependency) `Apache-2.0` `non-root`

<a id="compat-perf"></a>
### Performance & system tweaks

* [infinix-optimizer](compatible/infinix-optimizer) - Cleaned non-root optimization module with backup/restore `non-root` `rollback`
* [kxtweaks-safe](compatible/kxtweaks-safe) - Safe non-root subset of KxTweaks with clean rollback `non-root` `rollback`
* [light-core](compatible/light-core) - Cleaned core module with unsafe/obfuscated calls stripped and valid ASCII `id` `non-root` `rollback`
* [sadpf-adpf](compatible/sadpf-adpf) - On-demand ADPF hint toggle with Telegram redirect and blocking loop removed `Apache-2.0` `non-root`
* [ultraperf-booster](compatible/ultraperf-booster) - Safe Android 12+ fixed performance mode and `activity_manager` `device_config` toggle; stripped `ro.*`, `kill-all` and daemon loop `non-root` `rollback`

<a id="compat-network"></a>
### Network & DNS

* [netguard-x](compatible/netguard-x) - AdGuard DNS-over-TLS Private DNS toggle with backup/restore and API >=28 guard `non-root` `rollback`

<a id="compat-utilities"></a>
### Utilities & Shizuku helpers

* [bootloop-protector-axm](compatible/bootloop-protector-axm) - Non-root 3-boot counter guard that disables other AxManager plugins after incomplete boots, with status/reset action `non-root` `safe`
* [shizuku-auto-start](compatible/shizuku-auto-start) - Existence-checked Shizuku startup launcher with fixed `id` and integer `versionCode` `non-root` `safe`

--------------------

## Plugin catalog (`plugins/` — 565 folders)

All 565 original folders under [`plugins/`](plugins/) are grouped below. Run `python3 scripts/update_readme_catalog.py` to regenerate the complete `#001`–`#565` per-item bullet list in this exact style.

<!-- PLUGIN_CATALOG_START -->

### Category summary

* [FPS boosters & game modes](#fps-game) - **106** folders
* [Graphics, renderers & display](#graphics-display) - **48** folders
* [Performance & CPU/RAM tweaks](#perf-cpu-ram) - **152** folders
* [Battery, charging & thermal](#battery-thermal) - **18** folders
* [Network, DNS & connectivity](#network-dns) - **5** folders
* [System tools, audio & utilities](#system-tools) - **79** folders
* [Other plugins & resources](#other) - **157** folders

<!-- Run `python3 scripts/update_readme_catalog.py` to populate every #001-#565 entry inline. -->

<!-- PLUGIN_CATALOG_END -->

--------------------

## Building installable zips

Package every module under `compatible/` into installable `.zip` archives under `dist/`:

```bash
python3 scripts/build_compatible_zips.py
```

--------------------

## Annotations

* `non-root` - Runs using Shizuku / ADB shell privileges (no root required)
* `rollback` - Backs up original settings/props and restores them on toggle-off or uninstall
* `safe` - Lightweight helper with no destructive system modifications
* `MIT` / `Apache-2.0` - Upstream license retained in source attribution

--------------------

## Safety & disclaimer

* Original archives under [`plugins/`](plugins/) are third-party files; inclusion here does **not** certify safety or compatibility.
* Cleaned modules under [`compatible/`](compatible/) remove known unsafe patterns (thermal disabling, `ro.*` writes, `rm -rf /data`, `logcat -G`, obfuscated `base64`/`eval`, redirects, and blocking loops), though behavior still varies by Android version and OEM.
* Always review scripts before installing and keep a backup.

## Contributing

Pull requests and issues are welcome. Open an [issue](https://github.com/krishna3163/OmniShizuku-AxPlugin/issues) with the plugin folder name, original source, and device/Android version details.

## License

Original plugin files and trademarks belong to their respective authors. Repository packaging and docs follow the [LICENSE](LICENSE).

--------------------

Part of the [OmniShizuku](https://github.com/krishna3163/OmniShizuku) ecosystem.
