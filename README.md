# OmniShizuku AxPlugin Collection

<p align="center">
  <strong>A community collection of AxManager-compatible plugins and resources, plus audited & cleaned OmniShizuku/AxManager-compatible builds under <code>compatible/</code>.</strong>
  <br />
  Browse the category index, inspect plugin features, or generate installable zips directly from GitHub.
</p>

<p align="center">
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin"><img src="https://img.shields.io/github/stars/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&logo=github&color=181717" alt="GitHub stars"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/network/members"><img src="https://img.shields.io/github/forks/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&logo=github&color=181717" alt="GitHub forks"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/issues"><img src="https://img.shields.io/github/issues/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&color=orange" alt="Issues"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/blob/main/LICENSE"><img src="https://img.shields.io/github/license/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge" alt="License"></a>
</p>

---

## Plugin Index (565 / 565 Audited)

- [Cleaned Compatible Plugins (`compatible/`)](#compatible-plugins)
- [Category Index (`plugins/` — 565 folders)](#category-index)
  - [FPS Boosters & Game Modes](#fps-game) — **106**
  - [Graphics, Renderers & Display](#graphics-display) — **48**
  - [Performance & CPU/RAM Tweaks](#perf-cpu-ram) — **152**
  - [Battery, Charging & Thermal](#battery-thermal) — **18**
  - [Network, DNS & Connectivity](#network-dns) — **5**
  - [System Tools, Audio & Utilities](#system-tools) — **79**
  - [Other Plugins & Resources](#other) — **157**
- [Build Installable Zips](#building-zips)
- [Repository Layout](#repository-layout)
- [Compatibility & Safety](#compatibility-and-safety)

<p align="center">
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible"><strong>Browse cleaned compatible plugins →</strong></a>
  &nbsp; · &nbsp;
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins"><strong>Browse all 565 plugins →</strong></a>
  &nbsp; · &nbsp;
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/issues"><strong>Report an issue →</strong></a>
</p>

<a id="compatible-plugins"></a>
## Cleaned Compatible Plugins (`compatible/`)

All **565 plugin folders** under `plugins/` were audited for OmniShizuku / AxManager non-root compatibility. Original archives remain untouched under `plugins/`, while cleaned, unobfuscated, reversible POSIX `#!/system/bin/sh` modules live under [`compatible/`](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible):

- **Valid metadata**: unique ASCII `id`, integer `versionCode`, `name`, `version`, `author`, and `description` in `module.prop`.
- **Safe scripts**: LF line endings, `sh -n` validated, and free of thermal disabling, `ro.*` writes, `rm -rf /data`, `logcat -G`, Telegram redirects, obfuscated `base64`/`eval`, and blocking foreground loops.
- **Reversible changes**: backup/restore state in `service.sh`, on-demand toggles in `action.sh`, and clean rollback in `uninstall.sh`.

For Batches 1–34 (entries 1–200), see [`compatible/README.md`](https://github.com/krishna3163/OmniShizuku-AxPlugin/blob/main/compatible/README.md). Below are the **18 modules added in Batches 35–46** (Draft PRs #8–#18, entries 201–565 — also indexed in `compatible/AUDIT_BATCHES_35_46.md`):

- **`infinix-optimizer/`** (PR #8, #201–#230) — Cleaned non-root optimization with backup/restore.
- **`kxtweaks-safe/`** (PR #8, #201–#230) — Safe subset of `KxTweaks` with rollback.
- **`light-core/`** (PR #8, #201–#230) — Stripped unsafe/obfuscated calls; clean ASCII `id`.
- **`lowtexyih-lite-skiagl/`** (PR #9, #231–#260) — Safe SkiaGL renderer backend toggle + rollback.
- **`lowtexyih-lite-skiavk/`** (PR #9, #231–#260) — Safe SkiaVK renderer backend toggle + rollback.
- **`mlbb-game-overlay/`** (PR #10, #261–#290) — Consolidated `ML90FPS`/`ML_120FPS` into real `90fps → 120fps → off` `game_overlay` toggle.
- **`lowtexyih-codm-62/`** (PR #10, #261–#290) — Cleaned CODM performance overlay + rollback.
- **`netguard-x/`** (PR #11, #291–#320) — AdGuard DoT Private DNS toggle with backup/restore & API ≥28 guard.
- **`renz-fps-force/`** (PR #12, #321–#350) — Fixed malformed version & broken `uninstall.sh`; `60 → 90 → 120 → default` toggle.
- **`sadpf-adpf/`** (PR #13, #351–#380) — Apache-2.0 ADPF hint toggle; removed Telegram redirect & blocking loop.
- **`skiagl-renderer-kzyoo/`** (PR #14, #381–#410) — MIT SkiaGL backend; removed `eval` force-stop-all-apps loop & screen-lock `keyevent 26`.
- **`skiavk-renderer-kzyoo/`** (PR #14, #381–#410) — MIT SkiaVK backend; removed `eval` force-stop-all-apps loop & screen-lock `keyevent 26`.
- **`ultraperf-booster/`** (PR #15, #411–#440) — Safe Android 12+ fixed performance mode + `device_config` toggle; stripped `ro.*`, `kill-all` & daemon loop.
- **`winscale-compat/`** (PR #16, #441–#470) — Apache-2.0 pure-POSIX `100% → 85% → 75% → reset` display scaler (no `bc` needed).
- **`bootloop-protector-axm/`** (PR #16, #441–#470) — Safe 3-boot counter guard with numeric validation, `action.sh` reset & cleanup.
- **`sfrevert-redvel/`** (PR #17, #501–#530) — Per-key backup/restore of 17 SurfaceFlinger debug duration/offset properties.
- **`shizuku-auto-start/`** (PR #17, #501–#530) — Fixed invalid `id=1.0`/`versionCode=1.0`; existence-checked `start.sh` launcher.
- **`codm-booster-light/`** (PR #18, #531–#565) — Safe CODM `game_overlay` (`0.85x, 120 FPS`) + `0.5x` animation toggle with backup/restore.

<a id="category-index"></a>
## Category Index (`plugins/` — 565 Folders)

| Category | Count | Anchor |
|---|---:|---|
| Performance & CPU/RAM Tweaks | 152 | [`#perf-cpu-ram`](#perf-cpu-ram) |
| FPS Boosters & Game Modes | 106 | [`#fps-game`](#fps-game) |
| System Tools, Audio & Utilities | 79 | [`#system-tools`](#system-tools) |
| Graphics, Renderers & Display | 48 | [`#graphics-display`](#graphics-display) |
| Battery, Charging & Thermal | 18 | [`#battery-thermal`](#battery-thermal) |
| Network, DNS & Connectivity | 5 | [`#network-dns`](#network-dns) |
| Other Plugins & Resources | 157 | [`#other`](#other) |
| **Total** | **565** | — |

To expand the full **#001–#565** per-file catalog list (with category, file type, size, and links) directly into this `README.md`, run:

```bash
python3 scripts/update_readme_catalog.py
```

<!-- PLUGIN_CATALOG_START -->
<!-- Run `python3 scripts/update_readme_catalog.py` to populate the full #001-#565 categorized listing. -->
<!-- PLUGIN_CATALOG_END -->

<a id="building-zips"></a>
## Building Installable Zips

```bash
python3 scripts/build_compatible_zips.py
```

This packages every module under `compatible/` into installable `.zip` files under `dist/`.

<a id="repository-layout"></a>
## Repository Layout

```text
OmniShizuku-AxPlugin/
├── compatible/
│   ├── <clean-module>/
│   │   ├── module.prop
│   │   ├── service.sh
│   │   ├── action.sh
│   │   └── uninstall.sh
│   ├── README.md
│   └── AUDIT_BATCHES_35_46.md
├── plugins/
│   ├── <plugin-name>/
│   │   ├── <plugin-file>
│   │   └── README.md
│   └── ...
├── scripts/
│   ├── build_compatible_zips.py
│   └── update_readme_catalog.py
└── README.md
```

<a id="compatibility-and-safety"></a>
## Compatibility and Safety

- Original archives under `plugins/` are third-party files; inclusion here does **not** mean every item is safe, maintained, or guaranteed to work on every device.
- Cleaned modules under `compatible/` target non-root Shizuku/AxManager shell execution and include rollback scripts, though actual behavior still depends on Android version and OEM implementation.
- Always review a plugin's source before installing or running it, keep a backup, and only install files from sources you trust.

## Contributing & Issues

Found a broken file, incorrect description, or compatibility problem? Please [open an issue](https://github.com/krishna3163/OmniShizuku-AxPlugin/issues) with the plugin folder name and relevant details.

## Disclaimer

This repository is provided for archival, discovery, and community reference purposes. Plugin names, files, and trademarks belong to their respective authors. The repository maintainer is not responsible for damage, data loss, device instability, or other issues caused by third-party files.

---

<p align="center">
  Part of the <a href="https://github.com/krishna3163/OmniShizuku">OmniShizuku</a> ecosystem.
  <br />
  <sub>Built for easier plugin discovery. Respect original authors and their licenses.</sub>
</p>
