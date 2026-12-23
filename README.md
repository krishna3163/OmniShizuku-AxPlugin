# OmniShizuku AxPlugin Collection

<p align="center">
  <strong>A community collection of AxManager-compatible plugins and resources, plus audited & cleaned OmniShizuku/AxManager-compatible builds under <code>compatible/</code>.</strong>
  <br />
  Browse the catalog, explore individual plugin details, or build clean installable zips directly from GitHub.
</p>

<p align="center">
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin"><img src="https://img.shields.io/github/stars/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&logo=github&color=181717" alt="GitHub stars"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/network/members"><img src="https://img.shields.io/github/forks/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&logo=github&color=181717" alt="GitHub forks"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/issues"><img src="https://img.shields.io/github/issues/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge&color=orange" alt="Issues"></a>
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/blob/main/LICENSE"><img src="https://img.shields.io/github/license/krishna3163/OmniShizuku-AxPlugin?style=for-the-badge" alt="License"></a>
</p>

---

## Explore the collection

All **565 plugin/resource folders** under `plugins/` have been audited for OmniShizuku and AxManager compatibility. Original third-party archives remain untouched under `plugins/`, while cleaned, unobfuscated, reversible non-root modules live under `compatible/`.

<p align="center">
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible"><strong>Browse cleaned compatible plugins →</strong></a>
  &nbsp; · &nbsp;
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins"><strong>Browse original archive catalog →</strong></a>
  &nbsp; · &nbsp;
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/releases"><strong>Large-file downloads →</strong></a>
  &nbsp; · &nbsp;
  <a href="https://github.com/krishna3163/OmniShizuku-AxPlugin/issues"><strong>Report an issue →</strong></a>
</p>

## Compatible plugins (`compatible/`)

Modules in [`compatible/`](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible) are cleaned, human-readable POSIX `#!/system/bin/sh` plugins built for **OmniShizuku / AxManager** (non-root shell context):

- **Valid metadata**: unique ASCII `id`, integer `versionCode`, `name`, `version`, `author`, and `description` in `module.prop`.
- **Safe scripts**: LF line endings, syntax-checked with `sh -n`, and no thermal disabling, `ro.*` property writes, `rm -rf /data`, `logcat -G`, Telegram redirects, obfuscated `base64`/`eval`, or blocking foreground loops.
- **Reversible changes**: backup/restore state in `service.sh`, on-demand toggles in `action.sh`, and clean rollback in `uninstall.sh`.

See [`compatible/README.md`](https://github.com/krishna3163/OmniShizuku-AxPlugin/blob/main/compatible/README.md) for the full Batches 1–34 audit table, and `compatible/AUDIT_BATCHES_35_46.md` (Draft PR #19) for the Batches 35–46 index covering Draft PRs #8–#18 (entries 201–565).

### Building installable `.zip` archives

```bash
python3 scripts/build_compatible_zips.py
```

This packages every module under `compatible/` into installable `.zip` files under `dist/`.

## Featured plugins

A quick selection from the original catalog. Each **Open / Download** link takes you to that plugin's folder, where you can review its README and download the archive.

| Plugin | Short description | Download |
|---|---|---|
| **DNS-set Plugin Net Optimizer** | DNS and network-optimization themed plugin archive. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/DNS-set_Plugin_Net_Optimizer) |
| **Performance-AI V2.2** | Performance-tuning themed AxManager plugin archive. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/Performance-AI_V2.2_(AxM_Plugin)) |
| **SkiaGL Renderer v1.0** | Renderer-related plugin for the SkiaGL graphics path. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/SkiaGL_Renderer_[_AxM_Plugin]_v1.0) |
| **SkiaVK Renderer v1.0** | Renderer-related plugin for the Skia Vulkan path. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/SkiaVK_Renderer_[_AxM_Plugin]_v1.0) |
| **Shell-AI x AxManager** | Shell/AI-themed AxManager plugin archive; detailed feature list is not included in its current README. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/Shell-Ai_x_AxManager_plugin) |
| **AXM CODM VIP** | Call of Duty: Mobile-labelled plugin archive. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/AXM_CODM_VIP_PLUGIN) |
| **ZYV3X VIP** | VIP-labelled AxManager plugin archive; functionality is not specified in its current README. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/ZYV3X_VIP_PLUGIN) |
| **SUKUNA VIP** | VIP-labelled AxManager plugin archive; functionality is not specified in its current README. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/SUKUNA_VIP_PLUGIN) |
| **ARISE VIP** | VIP-labelled AxManager plugin archive; functionality is not specified in its current README. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/ARISE_VIP_PLUGIN_(🥜)) |
| **ACU Non-Root Plugin** | Non-root-labelled AxManager plugin archive. Check its files for exact requirements and features. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/%5BAX-NON-ROOT-PLUGIN%5DACU) |
| **Drake.plugin** | AxManager plugin archive; detailed functionality is not documented in its current README. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/Drake.plugin) |
| **S26 Ultra Balance** | Device-profile-labelled plugin for the Samsung Galaxy S26 Ultra. Verify device compatibility before use. | [Open / Download](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins/S26Ultra_Balance_AxManager_Plugin_v1) |

> **Note:** Original archives under `plugins/` are third-party files and are **not** certified safe or compatible. Prefer the cleaned modules under `compatible/` whenever available.

## Repository layout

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
│   └── build_compatible_zips.py
└── README.md
```

## Downloading files

- **Cleaned compatible plugins:** clone the repo and run `python3 scripts/build_compatible_zips.py`, or browse [`compatible/`](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/compatible).
- **Original third-party archives:** open the [plugin catalog](https://github.com/krishna3163/OmniShizuku-AxPlugin/tree/main/plugins), read its `README.md`, and use GitHub's **Download raw file** option.

> **Large files:** GitHub's normal repository browsing does not contain several files larger than the repository's 49 MB handling limit. Those files are provided separately through the [large-files release](https://github.com/krishna3163/OmniShizuku-AxPlugin/releases/tag/v1.0-large-files).

## Large files hosted in Releases

The following files were skipped from the regular repository and are available in [Release `v1.0-large-files`](https://github.com/krishna3163/OmniShizuku-AxPlugin/releases/tag/v1.0-large-files):

| File | Reported size |
|---|---:|
| `120FPS + AIMLOCK.zip` | 111.4 MB |
| `BLOODSTRIKE CONFIG UPDATE FREE VERSION.zip` | 162.0 MB |
| `LOSKISAV FREE CONFIG.zip` | 789.8 MB |
| `Pubg Mobile Optimizer V1.3 [ Natsu Modz] (2).zip` | 541.4 MB |
| `RealmeUI EXP 12.3.zip` | 504.3 MB |
| `SHIZUKO MONSTER👹.zip` | 170.0 MB |

## Compatibility and safety

- Original archives under `plugins/` are third-party files; inclusion here does **not** mean every item is maintained, verified, or guaranteed to work on every device.
- Cleaned modules under `compatible/` target non-root Shizuku/AxManager shell execution and include rollback scripts, though actual behavior still depends on Android version and OEM implementation.
- Always review a plugin's source before installing or running it, keep a backup, and only install files from sources you trust.

## Contributing

Contributions that improve documentation, correct metadata, report broken downloads, or add properly attributed items are welcome.

1. Open an issue describing the plugin or problem.
2. Include the original source link and relevant version/device details.
3. For a contribution, submit a pull request with a clear description and attribution.
4. Do not upload files that you do not have permission to redistribute.

## Issues and support

Found a broken file, incorrect description, or compatibility problem? Please [open an issue](https://github.com/krishna3163/OmniShizuku-AxPlugin/issues) and include the plugin folder name and relevant details.

## Disclaimer

This repository is provided for archival, discovery, and community reference purposes. Plugin names, files, and trademarks belong to their respective authors. The repository maintainer is not responsible for damage, data loss, device instability, or other issues caused by third-party files. Always verify the original source, license, and permissions before use.

---

<p align="center">
  Part of the <a href="https://github.com/krishna3163/OmniShizuku">OmniShizuku</a> ecosystem.
  <br />
  <sub>Built for easier plugin discovery. Respect original authors and their licenses.</sub>
</p>
