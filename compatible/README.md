# Compatible Plugins (First 4 Audited)

Cleaned, unobfuscated, OmniShizuku-compatible versions of the first 4 items in `plugins/`:

| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `(AXM)CAL•OF•DUTY_PLUGIN` | `compatible/zeroframe-codm/` | Fixed relative `./service.sh`, removed bare `pm clear` & `uninstall.sh` data wipe / `adb shell`, added original settings backup & restore |
| `120_Fps_+_120_Hz_Refresh_Rate_💥💥` | `compatible/refresh-120hz-simple/` | Converted SetEdit refresh-rate values into a valid module with `module.prop`, `service.sh`, `action.sh`, `uninstall.sh` |
| `120hz調整_-_Xylo` | `compatible/chosei-120hz/` | Decoded base64 `eval` scripts to plain shell, normalized `id=chosei_120hz` (ASCII) and `versionCode=2` (int), safe `ui_print` fallback |
| `ABOMINATION_(Extract_first)` | `compatible/abomination-auto/` + `compatible/abomination-sf-v9/` | Split nested ZIP bundle into 2 standalone valid plugins with ASCII IDs, integer `versionCode`, non-interactive `action.sh` (removed hanging `getevent`), and `awk` instead of missing `bc` |

Run `python3 scripts/build_compatible_zips.py` to generate installable `.zip` archives under `dist/`.
