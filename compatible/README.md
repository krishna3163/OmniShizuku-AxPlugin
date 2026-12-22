# Compatible Plugins (First 8 Audited)

Cleaned, unobfuscated, OmniShizuku-compatible versions of the first 8 items in `plugins/` (original archives remain untouched):

## Batch 1 (1–4)
| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `(AXM)CAL•OF•DUTY_PLUGIN` | `compatible/zeroframe-codm/` | Fixed relative `./service.sh`, removed bare `pm clear` & `uninstall.sh` data wipe / `adb shell`, added backup & restore |
| `120_Fps_+_120_Hz_Refresh_Rate_💥💥` | `compatible/refresh-120hz-simple/` | Converted SetEdit refresh-rate values into a valid module |
| `120hz調整_-_Xylo` | `compatible/chosei-120hz/` | Decoded base64 `eval` scripts to plain shell, ASCII `id=chosei_120hz`, int `versionCode=2`, `ui_print` fallback |
| `ABOMINATION_(Extract_first)` | `compatible/abomination-auto/` + `compatible/abomination-sf-v9/` | Split nested ZIP into 2 standalone modules, removed blocking `getevent`, replaced `bc` with `awk` |

## Batch 2 (5–8 + Skip)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `ABOMINATION_(_extract_first_)` | Duplicate bundle (skipped) | Nested `AUTO.zip` + `SF tweak.zip` variant already covered by Batch 1 splits |
| `ADPF-Engine-V5` | `compatible/adpf-engine-v5/` | Removed `nohup am start` YouTube popup, added toggle `action.sh` & proper prop reset in `uninstall.sh` |
| `AIMBOT_FOR_CODM_AND_AIM_ASSIST` | **Flagged / Skipped** | Third-party game-cheat `.apk`, not an AxPlugin module |
| `ANGLE_DRIVER_BY_SASUKETWEAKS_[AXM]` | `compatible/angle-driver-codm/` | **Critical fix**: removed `cmd package revoke --all-permissions` on all Google packages and silent `pm uninstall` of Photos/apps; fixed float `versionCode`, invalid `pm trim-caches`, and ANGLE rollback |
| `AOSP-Debloater-v2.0` | `compatible/aosp-debloater-v2/` | Added integer `versionCode=1945`, removed `chmod -R 777`, removed `$AXERON` gate |

Run `python3 scripts/build_compatible_zips.py` to generate installable `.zip` archives under `dist/`.
