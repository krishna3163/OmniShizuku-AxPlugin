# Compatible Plugins (First 90 Entries Audited)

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

## Batch 6 (23–26)
| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `AXBalanceWebUI_AXManager_v7` | `compatible/ax-balance-webui/` | Removed broken 4-byte `.jpg` banner, wired real `cached_apps_freezer`/`app_standby`/`adaptive_battery` service + toggle `action.sh` + clean rollback |
| `AXHyperBoost_v2_1_FPS_UNLOCK_NATIVE` | `compatible/ax-hyperboost/` | Stripped 17MB unused PNGs & placeholder-only `.so` stubs, fixed bare `axengine` PATH bug, removed `chmod 777` & root-only sysfs/thermal writes, kept safe 4-profile switcher |
| `AXM_CODM_VIP_PLUGIN` | `compatible/axm-codm-vip/` | Fixed non-integer `versionCode=V5` → `5`, **removed critical `pm clear`/`pm uninstall com.android.angle` bug** from `uninstall.sh`, removed root-only CPU online writes |
| `AXM_ERESHIKIMAZ_GAMING_TWEAK_(2)-1` | `compatible/ereshikimaz-gaming-tweak/` | Removed invalid `adb shell` prefixes, broken `= 1` lines, Samsung GOS/thermal disabling, Telegram popup, slow `1.6x` animations, and `echo"..."` syntax typos; added toggle & rollback |

## Batch 7 (27–30)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `AXM_ERESHIKIMAZ_GAMING_TWEAK_(2)` | Duplicate (skipped) | Exact duplicate of `AXM_ERESHIKIMAZ_GAMING_TWEAK_(2)-1` (`30,282 B`) |
| `AXM•ZØGEN•BLOODS_STRIKE-1` + `AXM•ZØGEN•BLOODS_STRIKE` | `compatible/zogen-blood-strike/` | Exact duplicates; **critical fix**: removed full global `device_config` wipe loop from `uninstall.sh`, ASCII `id`, integer `versionCode=1`, targeted rollback for `com.netease.newspike` |
| `AXM•ZØGEN•CODM•STABLE•FPS-1` | `compatible/zogen-codm-stable-fps/` | ASCII `id`, integer `versionCode=2`, fixed undefined `$CODM` var, removed `ro.`/`persist.hwui.renderer` & root-only CPU online writes, added clean rollback |

## Batch 8 (31–34)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `AXM•ZØGEN•CODM•STABLE•FPS` | Duplicate (skipped) | Exact duplicate of `AXM•ZØGEN•CODM•STABLE•FPS-1` (`259,026 B`) |
| `AX_IMMUNE_DEBUGGING` | `compatible/ax-debugging-immune/` | **Security fix**: removed infinite `while true` loop, `stop`/`start adbd` kill, `persist.adb.tcp.port=5555` network exposure, and `persist.adb.notify=0` hidden notification; converted to safe one-shot Wireless Debugging toggle |
| `AX_MANGER_NO_ROOT_ONLY_Plug_40.zip` | Mega-bundle (deferred) | 26.4 MB archive containing ~44 nested plugins (`Core tools/`, `Celestial Updated/`, `Games booster/`, `Tools ax/`, `tools/`) |
| `AX_MANGER_NO_ROOT_ONLY_Plug_40.zip_(1)` | Duplicate (skipped) | Exact duplicate of `AX_MANGER_NO_ROOT_ONLY_Plug_40.zip` (`26,462,677 B`) |

## Batch 9 (35–38)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `AZenith-4-3` | Root-Only (skipped) | Magisk/KernelSU/APatch module renamed `.bin` with native daemon binaries, `/data/adb/.config/AZenith`, `resetprop --delete`, and `azenithtoast.apk` |
| `AdShieldPro_AXManager_v5_3` + `AdShield_AXManager_WebUI_v1` + `AdShield_AXManager_WebUI_v5_1` | `compatible/adshield-pro/` | Consolidated 3 versions to v5.3 (`versionCode=530`), dropped broken 4-byte `.jpg` banner, wired real Private DNS (DoT) backup/toggle/restore using `dns.adguard-dns.com` |

## Batch 10 (39–42)
| Original | Fixed Folder | Key Fixes |
|---|---|---|
| `Adaptive-Composition-Engine_V4` | `compatible/adaptive-composition-engine/` | Removed missing APK unzip, `su`/`0777` calls, SD-card script drop, and YouTube/Telegram ad spam; added real prop rollback |
| `AkuriBoost` | `compatible/akuriboost/` | Fixed ID spaces, broken `post-fs-data.sh` syntax, undefined `set_dns`/`$app`, invalid `system.prop` `setprop` lines, thermal override, and infinite loop |
| `AndroidSourcegl` | `compatible/android-source-gl/` | Fixed ID spaces, added integer `versionCode=1`, removed thermal throttle disable, renderer disable, VSync disable, and broken `reset_device_config` call |
| `Anti_Overheat-1` | `compatible/anti-overheat/` | Fixed ID spaces & float `versionCode`, removed `thermalservice override-status 0`, removed heat-inducing `min_refresh_rate=120` & `mobile_data_always_on=1`, stopped forcing 60Hz on uninstall |

## Batch 11 (43–46)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Anti_Overheat` | Duplicate (skipped) | Exact duplicate of `Anti_Overheat-1` (`573,807 B`) |
| `AnySkia` | `compatible/anyskia/` | Fixed capital `VersionCode` → `versionCode=131`, removed `chmod -R 777` & `axeronPlugin` stripping, **removed destructive `other/bye.sh` (`cmd activity crash` loop on all apps)**, wired safe `skiagl`↔`skiavk` toggle & rollback |
| `AppEraser_AXManager_WebUI_v2` | `compatible/app-eraser/` | Removed broken 4-byte `.jpg` banner; converted empty scripts to safe read-only bloatware scanner (never auto-uninstalls) |
| `Astrax-v0.5.0-beta.1_(Safefileku)` | Incomplete beta (skipped) | `astrax.sh` has `#no content yet`, superseded by `Astrax-v0.5.0-beta.3` in Batch 12 |

## Batch 12 (47–50)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Astrax-v0.5.0-beta.3` | `compatible/astrax-telemetry-lite/` | Fixed leading-zero `versionCode=05` → `5`, removed `§-∆` placeholders & `sed` typos; safe `adservices`/`runtime_native`/`activity_manager` telemetry reduction + toggle & clean rollback |
| `AutoPreLoad-Performance(250911)` | Duplicate (skipped) | Older version already consolidated into Batch 3's `compatible/auto-preload/` |
| `Auto_Latch_Unsignaled-V2` + `Auto_Latch_Unsignaled-V5` | `compatible/auto-latch-unsignaled/` | Consolidated V2 & V5 (`versionCode=5`); removed `su`/`0777`, missing `system/*` unzip, ad spam & temp script drops; added clean rollback |

## Batch 13 (51–54)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `AxAdaptiveGaming` | `compatible/ax-adaptive-gaming/` | Added integer `versionCode=1` & `uninstall.sh`, removed cross-app `/sdcard/Android/data/*/cache` wipe, replaced battery-draining 5s infinite polling loop with on-demand thermal check |
| `AxM_All_Plugins_in_1` | Mega-bundle (deferred) | 12.4 MB archive bundle |
| `AxManager.mais.de.40.módulos` | Mega-bundle (deferred) | 22.5 MB archive bundle |
| `AxManager.mais.de.40.módulos_(1)` | Duplicate (skipped) | Exact duplicate of `AxManager.mais.de.40.módulos` (`22,517,277 B`) |

## Batch 14 (55–78 — non-plugin entries skipped)
- Skipped **23 `AxManager_*` APK/install-log entries** (`AxManager_1.4.5.r312` through `AxManager_v1.4.7.r343_14700-release_2604052306`, plus 4 `.log` files) — manager APKs/logs, not plugins.
- Deferred **`AxMenager.97.módulos`** (mega-bundle).

## Batch 15 (79–82)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `AxPlugin` | Nested bundle (deferred) | 2.75 MB archive with 11 nested plugin ZIPs |
| `BATTERY_&_PERFORMANCE` | `compatible/battery-performance-dcx/` | Removed system-app `appops` stripping (18 ops), blocking `getevent` prompt, `eval log.tag` rewrite, Doze whitelist wipe, `bmgr enable 0`, and `am kill` loop in `uninstall.sh` |
| `BBoost[24102025]` | `compatible/bnoop-boost/` | Removed `sqlite.syncmode=OFF`, Wi-Fi suggestion wipe, `thermalservice override-status 0`, `kill-all`, `peak_refresh_rate=-1`, and `/sdcard/Btool` writes; added clean rollback |
| `BR-60-90-120FPS` | `compatible/br-60-90-120fps/` | Converted CRLF → LF, removed `/sdcard/BR-FPS.log`, undocumented `SurfaceFlinger 1008` binder call & `swapinterval=0`, replaced broken `restart` uninstall with clean refresh-rate cycle & rollback |

## Batch 16 (83–86)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `BatteryOptimizer` | `compatible/battery-optimizer/` | Fixed **inverted 1/2 choice bug**, removed blocking `read -p` & hardcoded `/data/adb/modules/` path; added toggle & clean rollback |
| `Beast_Mode_No_Passcode` | `compatible/beast-mode/` | Fixed float `versionCode`, removed thermal-engine/zone disabling, CPU/GPU overclock & infinite loop, and **critical `cpu*/online=0` bug in `uninstall.sh`** |
| `Better_Frame_Rate_V1.0` | `compatible/better-frame-rate/` | Removed Telegram popup `action.sh`, `logcat -c`, root-only sysfs/VM writes, `/data/adb rm -rf`, and `/sdcard` log |
| `BosstingToolV2_(2)` | **SUSPICIOUS APK — Skipped** | 42.1 MB obfuscated AndLua/NP-Protected `.apk` bundling nested `.xapk` files (`Prrivify vpn.xapk`, `don't delete this.xapk`), Accessibility Service config, and Unicode zip-bomb-style deep path. **Delete from `plugins/` immediately.** |

## Batch 17 (87–90)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Bspoof` | **Unsafe Battery Spoof — Skipped** | Infinite loop runs `cmd battery set status 3`, `ac 0`, `temp 200`, and `unplug` while AC charging — risks battery health & thermal protection; `uninstall.sh` has zero rollback |
| `ButteryBattery_(1)` | `compatible/buttery-battery/` | Added missing `version=2.0`, integer `versionCode=20`, ASCII `id=buttery_battery`; fixed `exho` typo; removed infinite Doze loop, unreachable dead code, syntax error & root tracing writes; safe adaptive battery + freezer + standby toggle & rollback |
| `CLYNKK_VIP` | **CRITICAL MALWARE / BRICKWARE — Skipped** | Disguised as `FRAMEㄨ120FPS` CODM booster (`id=zibrekganing`): `service.sh` launches `brick.sh`, running **`wm size 100x100`**, **`wm density 600`**, `"brick now!!"` / `"system brick"` alerts, **`rm -rf /data/user/0/$CURRENT_APP/cache/*`**, and root sysfs writes. **Delete from `plugins/` immediately.** |
| `CMD-List-A16-(xiaomi)` | Reference docs (skipped) | Not a plugin — archive of ~100 Android 16 Xiaomi `cmd <service> help` `.txt` dumps |

Run `python3 scripts/build_compatible_zips.py` to generate installable `.zip` archives under `dist/`.
