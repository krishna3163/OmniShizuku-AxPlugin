# Compatible Plugins (First 22 Audited)

Cleaned, unobfuscated, OmniShizuku-compatible versions under `compatible/` (original `plugins/` archives remain untouched):

## Batch 1 (1–4)
| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `(AXM)CAL•OF•DUTY_PLUGIN` | `compatible/zeroframe-codm/` | Fixed relative `./service.sh`, removed bare `pm clear` & `uninstall.sh` data wipe / `adb shell`, added backup & restore |
| `120_Fps_+_120_Hz_Refresh_Rate_💥💥` | `compatible/refresh-120hz-simple/` | Converted SetEdit refresh-rate values into a valid module |
| `120hz調整_-_Xylo` | `compatible/chosei-120hz/` | Decoded base64 `eval` scripts to plain shell, ASCII `id=chosei_120hz`, int `versionCode=2`, `ui_print` fallback |
| `ABOMINATION_(Extract_first)` | `compatible/abomination-auto/` + `compatible/abomination-sf-v9/` | Split nested ZIP into 2 standalone modules, removed blocking `getevent`, replaced `bc` with `awk` |

## Batch 2 (5–9)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `ABOMINATION_(_extract_first_)` | Duplicate bundle (skipped) | Nested `AUTO.zip` + `SF tweak.zip` variant already covered by Batch 1 splits |
| `ADPF-Engine-V5` | `compatible/adpf-engine-v5/` | Removed YouTube auto-open, added toggle `action.sh` & proper prop reset in `uninstall.sh` |
| `AIMBOT_FOR_CODM_AND_AIM_ASSIST` | **Flagged / Skipped** | Third-party game-cheat `.apk`, not an AxPlugin module |
| `ANGLE_DRIVER_BY_SASUKETWEAKS_[AXM]` | `compatible/angle-driver-codm/` | **Critical fix**: removed `revoke --all-permissions` on Google packages and silent `pm uninstall` of Photos/apps; fixed float `versionCode`, invalid `pm trim-caches`, and ANGLE rollback |
| `AOSP-Debloater-v2.0` | `compatible/aosp-debloater-v2/` | Added integer `versionCode=1945`, removed `chmod -R 777` & `$AXERON` gate |

## Batch 3 (10–14)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `APL-(250911)` / `APL-(251020)` / `APL-(251116)` | `compatible/auto-preload/` | Latest `APL-(251116).bin` was a ZIP renamed `.bin`; removed `disown`/`bc`/`force-stop com.android.shell`/Telegram+`input tap`/`chmod 777`; added integer `versionCode=251116` & safe `uninstall.sh` |
| `APL_x_Game_Shell_script` | Nested bundle (skipped) | Contains duplicate `APL-(251020).zip` + EOL `[EOL-AX]G7X1.zip` |
| `ARISE_120FPS_PERFORMANCE` | `compatible/arise-120fps/` | Flattened extra wrapper subfolder so `module.prop` sits at ZIP root; removed hard Android-version block & `sleep 1` spam; added missing `uninstall.sh` |

## Batch 4 (15–18)
| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `ARISE_FREE_MODULE` | `compatible/arise-free-module/` | Underscore ID, removed root-only `drop_caches`, added full touch/phantom-proc rollback |
| `ARISE_GAME_DETECTE_ENGINE_V2` | `compatible/arise-game-detect-v2/` | Cleaned blank lines in `module.prop`, removed infinite `am kill-all` loop, added prop rollback |
| `ARISE_GAME_HUB_ENGINE` | `compatible/arise-game-hub-engine/` | Cleaned `module.prop`, removed infinite `am kill-all` loop & `am kill-all` in `uninstall.sh`, added prop rollback |
| `ARISE_LOW_LATENCY_ENGINE_ULTRA` | `compatible/arise-low-latency-ultra/` | Cleaned `module.prop`, removed 180s `am kill-all` loop, added prop rollback |

## Batch 5 (19–22)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `ARISE_System_VIP_PAID_V3` | `compatible/arise-system-vip-v3/` | Flattened wrapper subfolder, renamed `services.sh` → `service.sh`, removed GMS `READ_CONTACTS`/`WRITE_CONTACTS` revoke, Google appops loop, root-only sysfs/`drop_caches`, and `sleep 1` spam; added toggle `action.sh` & clean rollback |
| `ARISE_VIP_PLUGIN_(🥜)` | **CRITICAL MALWARE — Skipped** | Disguised payload (`id=device destroyer`, `description=I will destroye your fucking device`): attempts `wm size 100x100`, `wm density 10`, overwriting `/system/build.prop` & `/system/etc/hosts`, and `dd if=/dev/zero` wipe in `uninstall.sh`. **Delete from `plugins/` immediately.** |
| `AUTO` (5.6.0) + `AUTO[v6.4.0]` (6.4.0) | `compatible/auto-performance-v6/` | Consolidated to latest v6.4.0 with integer `versionCode=640`; removed undefined `$AXERONXBIN/onetime`, blocking `getevent` volume-key prompts, `dumpsys battery set temp 200`, `thermalservice override-status 0`, `captive_portal_mode 0`, `safety_center clear-data`, and `/data/data/*/cache` wipes |

Run `python3 scripts/build_compatible_zips.py` to generate installable `.zip` archives under `dist/`.
