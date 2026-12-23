# Compatible Plugins (First 200 Entries Audited)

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

## Batch 18 (91–98 — all 8 CMDLite entries consolidated)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `CMDLite-(250927)` / `(251129)` / `(251129)_2` / `(260101)` / `(260130)` / `(260130)_2` / `(260303)` / `(260303)_2` | `compatible/cmd-tweaks-lite/` | Consolidated all 8 versions/duplicate `.bin`+`.zip` pairs to latest `260303`. Removed 242 KB hex-gzip `eval`, `thermalservice inject-temperature 10`, `cmd battery set temp 200` loop, Google perm revokes, `/sdcard/Android/data` deletion, global `*_constants`/`device_config` wipes, `log.tag` rewrite, 3 AM `dex2oat` wake loop, root `root.sh` & Play Store popup. Kept safe Performance/Balanced toggle & rollback |

## Batch 19 (99–102)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `CODM3_PAID-1` + `CODM3_PAID` | `compatible/codm3-120hz/` | Exact duplicates (`261,272 B`); ASCII `id`, `versionCode=3`, fixed broken merged `setprcmd` line & `com.garena.game.cod` typo, invalid `device_config delete namespace`, and placebo props; safe Game Mode + toggle + rollback |
| `CODM60FPSLASTVERSION` | `compatible/codm-60fps-angle/` | Fixed stray `schedule)` syntax error in `service.sh`, added `versionCode=3`, removed GPU spoof (`Adreno (TM) 750`) & `single_buffer=1`; safe `useAngle=true` + triple buffering + rollback |
| `CODMGARENA` | `compatible/zxreii-codm-90fps/` | ASCII `id`, `versionCode=1`, added `service.sh`, fixed invalid 4-arg `device_config put game_overlay` syntax & removed placebo `debug.vulkan.*`/`debug.gpu.*` props; safe 90FPS overlay toggle + rollback |

## Batch 20 (103–106)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `CODM_CONFIG_V2` | **Flagged / Skipped** | 5.8 MB password-encrypted ZIP containing 3,328 `AIM_ASSIST_*` & `CONFIG_*` game-cheat/config files |
| `CODM_ULTRA_STABLE_AXMANAGER` | `compatible/codm-ultra-stable/` | Added `versionCode=2`, `service.sh`, `action.sh` toggle, and backup/restore `uninstall.sh` for 0.5x animation scale |
| `CODM_ZNT_BOOSTER_V1` | `compatible/zenitsu-codm-boost/` | **CRITICAL fix**: removed global `device_config` wipe loop from `uninstall.sh`; fixed `sleep1` typo & leading slash banner; safe CODM Game Mode + SkiaVK/animation toggle + targeted rollback |
| `COOLING_setedit_codes` | Placebo `.txt` (skipped) | TikTok SetEdit text snippet with nonexistent `fan_speed`/`cooling_level` keys |

## Batch 21 (107–110)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `COSMIC(1.4.7_-_Apollo_Gforce)_(Safefileku)` + `COSMIC(BETA_#1_AXM)_(RELEASE)_(Safefileku)_(2)` | `compatible/cosmic-apollo/` | Consolidated to `1.4.7` (`versionCode=147`). **CRITICAL fix**: removed `revoke --all-permissions` on Google packages & system-app `appops` stripping, asset `mv`, `SurfaceFlinger 1008`, and wrong `uninstall.sh` flags; safe ADPF/graphics hint toggle + rollback |
| `CPU-GPU-RAM-FPS-BATTERY` | `compatible/cpu-gpu-ram-fps/` | Removed `/sdcard` log, root sysfs writes & broken `restart` uninstall; safe non-root power/adaptive battery/freezer toggle + rollback |
| `CPU-GPU_Tweaks_AxManager` | `compatible/cpu-gpu-tweak/` | Added `versionCode=40`, `service.sh`, `action.sh`, `uninstall.sh`; dropped 4 MB unused banner, `thermalservice override-status 0`, `deviceidle disable`, `perf_harden=0`, `logcat -c/-G`, root sysfs writes & `ro.*` props |

## Batch 22 (111–114)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `CPU_Cooler` | Non-plugin `.apk` (skipped) | Standalone APK (`1.12 MB`), not an AxPlugin module |
| `CPU_Throttling_Test-1.3.4-13_(1)` | Non-plugin `.apk` (skipped) | Standalone benchmark APK (`4.84 MB`), not an AxPlugin module |
| `Cache_Cleaner_-1` + `Cache_Cleaner_-1_(Safefileku)` | `compatible/cache-cleaner/` | Exact duplicates (`242,175 B`); **critical fix**: removed `rm -rf /data/data/*/no_backup/*` & `app_webview/*`, cross-app cache wipes, `safety_center clear-data`, `font clear`, `lock_settings`/`autofill`/`batterystats`/`usagestats` resets, and `logcat -c/-G`. Kept safe `sm fstrim`, `cmd package art cleanup`, and `pm trim-caches` on-demand Action |

## Batch 23 (115–119)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Carlotta-Render-Tweaks` | Non-standard script pack (skipped) | Missing `module.prop`, nested `gugu/gaga/gigu/gogo/Carlotta.sh`, hardcodes `/storage/emulated/0/` & reads root sysfs |
| `Celestial-Flinger-Flux-2.2-15032026-release_(Safefileku)` | `compatible/celestial-flinger-flux/` | Stripped native `CFX32`/`CFX64` binaries, root `post-fs-data.sh` (`resetprop`), `$AXERONXBIN` copy & `logcat -G/-c`; kept safe SurfaceFlinger props + read-only frame-info Action (`awk` instead of `bc`) + rollback |
| `Celestial-Game-Opt-2.7` / `2.8` / `2.9` | `compatible/celestial-game-opt/` | Consolidated 3 versions to `2.9` (`versionCode=29`); stripped native binaries (`RC`/`kazuyoo`/`cnss_diag`), root `.rc` overrides, `logcat -G`, and **broken `uninstall.sh`** (Private DNS wipe, 60Hz force, doubled `for` syntax error, 35+ network deletes); kept safe Android 14+ ADPF & frame-rate hints + toggle + rollback |

## Batch 24 (120–126)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Celestial-Game-Opt_[_AxM,_KSU,_Other_]_2.6` | Skipped (older) | Older `v2.6` (`versionCode=26`) superseded by `compatible/celestial-game-opt/` (`v2.9`) in Batch 23 |
| `Celestial-Render-FlowX` (`1.5G` root / `1.6G` / `1.7G`) | `compatible/celestial-render-flowx/` | Consolidated to `v1.7G` (`versionCode=17`). **Critical fix**: stripped destructive `/data/data/*/no_backup/*` & `app_webview/*` deletes, `logcat -G/-c`, donation-redirect `action.sh`, `egl.cfg` writes, GPU/DDR 95°C thermal trip-point raise, `chmod 000` Adreno temp sensor, hardcoded Adreno 610 `1114800000` clock, `mount --bind`, `drop_caches` & root `.rc`. Kept safe SurfaceFlinger/HWUI/ADPF props + Android 14+ `device_config` flags, read-only status Action & clean rollback |
| `CelestialDivineLight` | **CRITICAL UNSAFE — Skipped** | `pgrep -f "thermal" \| xargs kill -9`, `chmod 000` on all `thermal_zone*`/`hwmon*` temp sensors, `mount -o bind /dev/null /vendor/bin/hw/thermal-hal-2-0`, 30+ `thermal-*.conf` overrides, 554 KB native binary & zero rollback |
| `Celestial_-_Flinger_-_Flux_[_AxM_-_KSU_-_Other_]_v2.0` | Skipped (older) | Older `v2.0` (`versionCode=20`) superseded by `compatible/celestial-flinger-flux/` (`v2.2`) in Batch 23 |
| `Celestial_-_Game_Opt_V2.8_[_AxM_]` | Skipped (older/dup) | Older `v2.8` (`versionCode=28`) superseded by `compatible/celestial-game-opt/` (`v2.9`) in Batch 23 |

## Batch 25 (127–132)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Celestial_Flinger_Flux_AxM_KSU_Other_2_0_Safefileku` | Skipped (older/dup) | Exact duplicate (`153,326 B`) of #125 (`v2.0`), superseded by `compatible/celestial-flinger-flux/` (`v2.2`) |
| `Celestial_Game_Opt_AxM,_KSU,_Other_2_3` / `2_4` / `2_5` | Skipped (older) | Superseded by `compatible/celestial-game-opt/` (`v2.9`) in Batch 23 |
| `Celestial_Kernel_Tweaks_KSU_Other_1_7T_Safefileku` | Root-Only (skipped) | KernelSU/Magisk-only (`resetprop -n dalvik.vm.*`, `/sys/devices/system/cpu/*/cpufreq`, `/proc/sys/kernel`/`vm`, `ro.*` props, `log.tag=S`) |
| `Celestial_Network_Opt_AxM_Ksu_Other_EOL_Revised_Safefileku` | `compatible/celestial-network-opt/` | Fixed `versionCode=000` → `10`; stripped root `post-fs-data.sh`, `/proc/sys/net/*` writes, `wifi_country_code=GB`, `preferred_network_mode=11`, `cmd phone data enable`, 39-key `netstats_*`/`netpolicy_*=0` wipe loop & destructive Private DNS wipe on uninstall. Kept safe DoT (`1dot1dot1dot1.cloudflare-dns.com`), Wi-Fi/BLE scan & verbose-logging reductions + toggle & backup/restore |

## Batch 26 (133–136)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `ChronoFPS` | KernelSU WebUI-only (skipped) | Empty `service.sh`/`uninstall.sh`; relies on CDN `kernelsu@1.0.6` WebUI JS + 2.7 MB banner `.png` |
| `Clean_Ram_(AxM_-_No_Root)` | **Obfuscated / Binary-packed — Skipped** | `id=KANG` v5.0.0: heavily base64+bzip2+gzip obfuscated scripts (`service.sh` 46 KB, `verify.sh` 117 KB) + two 453 KB opaque native binaries (`system/bin/NR`, `system/bin/R`) |
| `Clynkx-(Special-Edition)` | **CRITICAL UNSAFE — Skipped** | Disables thermal protection (`thermalservice inject-temperature ... 10`), wipes all global `*_constants` & `device_config`, attempts uninstalling 70+ system apps (MIUI security input, fingerprint HAL, camera, Samsung SM, grilservice), and deletes game files (`GenshinImpact`, `dragon2017`) in `uninstall.sh` |
| `ClynkxImmune` | `compatible/clynkx-immune/` | **CRITICAL fix**: removed global `device_config` wipe from `uninstall.sh` and unverified `/sdcard/Android/data/com.omarea.vtools/up.sh` execution; ASCII `id=clynkx_immune`, `versionCode=1`; kept safe Dcx400 telemetry-reduction flags + toggle + targeted backup/restore |

## Batch 27 (137–141)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Cmd` | Skipped (older/dup family) | `id=cmd_tweaks` pre-release (`249 KB` hex-gzip `eval` `customize.sh`) — same CMDLite/CMD-Tweaks family already consolidated in `compatible/cmd-tweaks-lite/` (Batch 18) |
| `Combo_Sendiri` | Nested bundle (deferred) | Archive of 4 nested plugin ZIPs (`CoreLatency`, `Ram Compaction 1.3`, `SkiaGL Renderer 1.0`, `belebele v1.3`) |
| `CoreBase` | **CRITICAL UNSAFE — Skipped** | `system/bin/reset` resets **all** global settings across every package via `cmd settings reset global "$a"`; sets `persist.log.tag=CORE` & blindly replays raw settings dump on uninstall |
| `CoreGameShell` | `compatible/coreshift-gameshell/` | Fixed `versionCode=v1.0` → `1`; stripped `thermalservice override-status 0/1`, infinite 15s polling loop, `vsync=false`, `memory-factor 2` & AxManager toast intents; safe on-demand Game Mode ↔ Normal Mode toggle + backup/restore |
| `CoreLatency` | Binary-only (skipped) | `service.sh` only launches two closed-source ELF binaries (`daemos`, `latency`) with no source or `uninstall.sh` |

## Batch 28 (142–146)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `CorePreload` | `compatible/coreshift-preload-metrics/` | Fixed `versionCode=v1.0` → `1`; stripped missing external `kasane` binary lookup, infinite 4s polling loop & AxManager toast intents; kept clean read-only memory/PSI/ZRAM metrics `action.sh` |
| `CoreShiftFrameworks` | Binary-packed (skipped) | 10 closed-source native ELF binaries (`core`, `core_benchmark`, `core_daemos`, `core_kratos`, etc.) + WebUI |
| `Cpu_Boost-2.0.0-1` + `Cpu_Boost-2.0.0` | `compatible/cpu-boost/` | Exact duplicates (`9,856 B`); added missing `module.prop`; stripped destructive `/data/data/*/no_backup/*` & `app_webview/*` deletes, `deviceidle disable`, infinite loop, `pkill -f "sleep 0."` bug & Battery Saver forcing; kept safe ADPF/hint-manager toggle + backup/restore |
| `DNS-set_Plugin_Net_Optimizer` | `compatible/dns-set-optimizer/` | Stripped destructive `/data/data/*/no_backup/*` & `app_webview/*` deletes, `wifi remove-all-suggestions`, `logcat -G/-c`, network app force-stops, Telegram popup & forced Private DNS disable; safe 4-provider DoT cycler (Cloudflare/Google/Quad9/AdGuard) + backup/restore |

## Batch 29 (147–151)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `DNS-set_Plugin_Net_Optimizer_(1)` | Duplicate (skipped) | Exact duplicate (`644,660 B`, `sha256:2fb7dcafb3ed`) of #146 (`compatible/dns-set-optimizer/`) |
| `DOC-20260316-WA0153` | Non-plugin `.apk` (skipped) | Standalone Android APK (`classes.dex`, `androidx.*`) renamed without `.apk` extension |
| `Daily_Tweaking` | **CRITICAL UNSAFE — Skipped** | Nested `daily-tweak.zip`: force-stops **all** packages, clears `lock_settings`/`font`/`safety_center`/`blob_store`/`wifi` suggestions, removes all system apps from Doze whitelist, `logcat -c` x999 + `logcat -G 512m` loop, and resets `appops` across all packages in `uninstall.sh` |
| `DexFusion-Engine-V5` | `compatible/dexfusion-engine/` | Dropped 1.47 MB banner, subscribe spam, root `su -c resetprop` calls & placebo `persist.sys.dex2pro_*` props; kept safe ART `dexopt_enabled`, `force_disable_pr_dexopt`, secondary ISA flag & `debug.usejit` + toggle & backup/restore |
| `DisableVsync120Hz` | Root-Only / Binary-only (skipped) | KSU/APatch module launching closed-source 7 KB ELF `system/bin/perlica` with `chmod 0777` |

## Batch 30 (152–156)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `Disable_V-sync_AxManager_Plugin_(No_Root)` | Unsafe / Placebo (skipped) | Disables VSync/choreographer (`disable_vsync=true`, `no_hw_vsync=1`, `choreographer.vsync=false`), 2.2 MB banner; `uninstall.sh` forces `fakevsync=1` |
| `DragonBoost2.8` | Root-Only / Outdated (skipped) | Magisk module writing `/proc/sys/vm/page-cluster`, ZRAM, Adreno snapshot sysfs & deprecated conflicting `ro.*`/`hw3d.force` props |
| `Drake.plugin` | Unsafe / No rollback (skipped) | Disables thermal service twice (`thermalservice override-status 0`, `debug.thermal.disable=1`, `persist.thermal.management=0`) with zero `uninstall.sh` |
| `EX-SIMPLE[V10.3.8]` | `compatible/ex-simple-perf/` | Fixed `versionCode=1038`; stripped `thermalservice override-status 0`, fake battery temp spoof (`250`), 5s polling loop, `$AXERONXBIN`, `jobscheduler monitor-battery off` & 39-key `netstats`/`netpolicy` delete; safe on-demand ADPF/SF/HWUI toggle + backup/restore |
| `FAST_CHARGING_setedit_codes` | Placebo `.txt` (skipped) | TikTok SetEdit snippet with nonexistent keys (`charging_speed=1`, `charging_control_disabled=1`, etc.) |

## Batch 31 (157–161)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `FIX_SMOKER_LAG_AND_STABLE_60_FPS` | Unsafe / No rollback (skipped) | Disables thermal service (`override-status 0`, `debug.thermal.disable=1`, `persist.thermal.management=0`), invalid spaces in `id`, zero `uninstall.sh` |
| `FIX_SMOKER_LAG_V3_[AX_MANAGER]📓` | **CRITICAL UNSAFE — Skipped** | `customize.sh` executes every installed package name (`pm list packages` → `"$a" &`), calls `SurfaceFlinger 1008`, disables HW overlays (`disable_hwc 1`), broken shell escapes |
| `FIX_SMOKER_LAG📓` | Unsafe / Broken (skipped) | Sets `logcat -G` to full RAM GB, moves missing `CRFX` binary into `$AXERONXBIN`, empty `uninstall.sh` |
| `FORKT_PANEL` | Complex WebUI (deferred) | 5.9 MB WebUI panel (3.1 MB GIF, 2.3 MB banner, 1.3 MB JS) launching background daemons into `/data/local/tmp/` with AxManager-only toast intents |
| `FPS_OPTIMIZER[PREMIUM]` | Duplicate (skipped) | Rebranded copy of `Better_Frame_Rate_V1.0` (`uninstall.sh` still logs `Better Frame Rate V1.0`), already cleaned in `compatible/better-frame-rate/` (Batch 16) |

## Batch 32 (162–166)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `FREE_NI_LIGHT_BAKA_I_BENTA_NYO_PA_TO` | Obfuscated / Unsafe (skipped) | `id=axmanager.prince` (`@justicelight`); base64 `eval` via `_execute_core`/`_rollback_core`, touches thermal props/service, `ro.config.low_ram`, fake `game_gfx_*` keys |
| `Fluid` | Unsafe Rollback (skipped) | `id=Fish` (`versionCode=1.0.3` float); simple `pm disable-user --user 0` on `applist.txt` with blind `pm enable` rollback (ignores prior disabled state) |
| `FolkPure_v1.4.6.r341_13180-debug` | Non-plugin `.apk` (skipped) | 40.9 MB Android APK (`40,882,977 B`), not a plugin archive |
| `FramePacing-2.5.0` | `compatible/frame-pacing/` | ASCII `id=frame_pacing`, int `versionCode=250`; stripped destructive `customize.sh` (`/data/data/*/no_backup/*` & `app_webview/*` deletes, `logcat -G/-c`, cross-app cache wipes), raw `SurfaceFlinger 1035` binder call, `AxManager.TOAST`, LTPO-killing `min_refresh_rate` lock, vendor `persist.sys.*` & placebo props; kept dynamic refresh-rate SF frame-pacing duration math + safe HWUI buffer flags, read-only `action.sh`, and targeted original-value backup/restore |
| `Frieren_Ai_non_root_version` | **CRITICAL MALWARE / SECURITY RISK — Skipped** | Curls `https://api.frieren-ai-system.com/v1/register` with device/chipset info & hardcoded key `FRN-789456-XANDER-2026`, attempts copying `su` to `/data/local/tmp/frieren_ai/` with `chmod 06755` (setuid root), sets `ro.debuggable 1`, `service.adb.root 1`, `persist.sys.root_access 3`, `ro.allow.mock.location 1`, and runs `pm grant android android.permission.ROOT`. **Delete from `plugins/` immediately.** |

## Batch 33 (167–171)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `G4uKxXawdV` | Binary-packed / Complex WebUI (skipped/deferred) | `id=spect` (`Specter 2.4 Lumine`, `sxSoleum`); launches 3 closed-source native ELF binaries (`system/bin/fred`, `specter`, `ywhy`), uses `chmod -R 777`, writes `/proc/sys/kernel/*panic*`, sets `debug.thermal.throttle.support=no` & `security.perf_harden=0`, hardcodes AxManager paths, 450 KB WebUI |
| `GAME-OPTIMIZER_BY_OWKININAM` | Non-plugin `.apk` (skipped) | 4.2 MB standalone Android APK (`4,205,403 B`), not a plugin archive |
| `GAME` | `compatible/driver-engine/` | `id=GFX-Optimizer` (`Driver-Engine V2`, `@zennzxc`); ASCII `id=driver_engine`, `versionCode=2`; stripped Play Store auto-open, `AxManager.TOAST`, subscribe spam, `notification post` package dump, global all-app `updatable_driver_production_opt_in_apps`/`game_driver_opt_in_apps` override, invalid `"sphal_libraries"` strings & broken `service.sh` (`debug.gfx.driver=0`). Kept safe UBWC gralloc + `updatable_driver_all_apps` toggle (`action.sh`) and targeted original-value backup/restore (`uninstall.sh`) |
| `GAMING_BOOSTER_FPS_AND_PERFORMANCE-1` | Unsafe / No rollback (skipped) | `id=SHAM` (`@SHAM`); disables thermal protection (`thermalservice override-status 0`, `persist.thermal.management=0`, `debug.thermal.disable=1`, `vendor.thermal.config=0`), locks `min_refresh_rate=120`, zero `uninstall.sh`, placebo `action.sh` |
| `GAMING_BOOSTER_FPS_AND_PERFORMANCE-2` | Exact duplicate (skipped) | Identical SHA256 (`7e29194007ba593905c68ed488e8bf463ac436165db079264a8fd5fb65b698a6`, `9,061 B`) of #170 |

## Batch 34 (172–200)
| Original | Status / Fixed Folder | Key Fixes / Notes |
|---|---|---|
| `GAMING_BOOSTER_FPS_AND_PERFORMANCE` | Exact duplicate (skipped) | Identical SHA256 (`7e29194007ba593905c68ed488e8bf463ac436165db079264a8fd5fb65b698a6`, `9,061 B`) of #170/#171 (thermal disable) |
| `GAMING_FIX_LAG` / `-1` / `-2` / `-3` | `compatible/gaming-fix-lag-overlay/` | All 4 exact duplicates (`24bee560...`, `11,142 B`); added `module.prop`, `action.sh` toggle & `uninstall.sh`; changed forced `0.6x` to safer `0.8x/120fps` overlay applied only to installed supported games (CODM, MLBB, Blood Strike) |
| `GAMING_MODE_PRO_V1_NO_ROOT_AX_MANAGER_MODULE_BY_SUIKA_CODES_` | Nested bundle (deferred) | 1.54 MB wrapper containing nested `Gaming Mode Pro v1.0.zip` |
| `GJmkJwm0gBq0fJ.rDfVJw` | Non-plugin `.lua` (skipped) | Standalone `.lua` script (`2,596 B`), not an AxPlugin archive |
| `GMI_SkiaGL_Performance_Edition3.1` | Skipped (overlapping/unsafe reset) | Overlaps with `compatible/anyskia/`; reads root sysfs, disables HDR types & blindly resets settings on uninstall |
| `GMS-Optimizer(23042026-released)` | Unsafe / Root-hybrid (skipped) | Disables GMS `DeviceAdminReceiver`/`GmsIntentOperationService`, root `post-fs-data.sh` XML patching, `logcat -G` |
| `GMS_AppOps_Optimizer` | **CRITICAL UNSAFE — Skipped** | Strips `RUN_IN_BACKGROUND`/`WAKE_LOCK`/`GET_ACCOUNTS`/`READ_PHONE_STATE` appops on `com.google.android.gms`, `gsf` & sync adapters (breaks push notifications, login & sync) |
| `GMS_Optimizer_AxM_KSU_Other_EOL_Revised_2_Safefileku` | Older/Unsafe (skipped) | Older GMS optimizer with same `DeviceAdminReceiver` disable & root XML patching as #180 |
| `GV2R_1.12-250711200-release` | Non-plugin `.apk` (skipped) | Standalone Android APK (`8.83 MB`), not a plugin archive |
| `Game-Asset-Prefetcher-1.0-11032026-release_(Safefileku)` | Binary-packed / Root-hybrid (skipped) | Copies & runs native `GAP`/`vmtouch` binaries in `$AXERONXBIN`, `logcat -G`, `/sdcard/kzyo_preload.log` |
| `Game-Dashbord-OptimizerV6.0(AxM-shell)_(Safefileku)` | `compatible/game-dashboard-opt/` | Stripped 17 KB ASCII spam, destructive `DEL.sh` & 100+ unverified Doze whitelists; kept safe Performance ↔ Balanced `cmd power` toggle + clean `uninstall.sh` |
| `GameBoostPlugin_AxManagerReady` | `compatible/game-boost-lite/` | Fixed non-standard `system/main.sh` layout, added int `versionCode=1`; stripped nonexistent keys & aggressive `background_process_limit 4`; kept safe `0.5x` animation toggle + backup/restore |
| `GameUnclokerEXT_EOL_(Safefileku)` | **Unsafe / Device Spoof — Skipped** | Spoofs Realme 14 5G (`RMX5070`/`SM6650`), deletes `/data/system/package_cache/*` in 24h loop, deletes `/data/data/*/cache/*`, Telegram auto-open |
| `Game_Control_Pref_1.7` | Non-plugin `.apk` (skipped) | Standalone Android APK (`7.20 MB`), not a plugin archive |
| `Game_Enhancer_[_ft._AxMngr._]` | **CRITICAL UNSAFE — Skipped** | Deletes `/data/data/*/no_backup/*` & `app_webview/*`, sets `debug.sf.late.sf.duration=72000000000000` (72s!) and invalid `glviewport.width=9` |
| `Game_Tuner` | Complex WebUI / Paid (deferred) | 1.68 MB `@justicelight` `light.menu` WebUI with embedded `.mp4` & JS |
| `Game_Tuner_by_light` | Duplicate/WebUI (deferred) | 1.06 MB lighter variant of #190 (`id=light.menu`) |
| `Game_space_1.5` | Non-plugin `.apk` (skipped) | Standalone Android APK (`12.48 MB`), not a plugin archive |
| `Games_Optimizer_V1` | Unsafe / Broken (skipped) | Telegram-redirect `action.sh`, `logcat -G 128K`, deprecated `uninstall.sh` (`debug.egl.hw=0`, `debug.sf.hw=0`, `video.accelerate.hw=0`) |
| `GamingBoost-kSU` | Root-Only `.rar` (skipped) | Tiny `688 B` KernelSU `.rar` archive |
| `GxPride_AXM_New_Integration_System_&_Domain_System_Safefileku` | `compatible/gx-pride-perf/` | Stripped `thermalservice override-status 0`, fake `power_check_max_cpu_1..4` (`105`), donation redirect & **broken `uninstall.sh`** (`trace_gpu_resources=true`, `force_msaa=true`); safe Performance ↔ Balanced toggle + HWUI target backup/restore |
| `HOT_60i_optimization` | Unsafe / Root-only (skipped) | Writes CPU/GPU governors, `start thermal-engine`, `/proc/` `drop_caches` writes, WebUI + `.mp4` |
| `HY8PVQPQRf` | Binary-packed / Complex WebUI (skipped) | `Specter 2.6 Lumine`, same closed-source ELF family (`fred`/`specter`/`ywhy`) as #167 |
| `HYD_TEST_CONFIG_AIM+` | **Flagged / Skipped** | 37.7 MB game-cheat/aim config ZIP (`37,692,378 B`) |
| `HYPERAX_Gaming_Turbo_v3.0.2_(1)` | **Unsafe / Root-only — Skipped** | Weakens security (`ro.hidden_api_policy=1`, `ro.permission_reviewer_required=false`, `package_verifier_enable=0`), 32 KB `service.sh`, 24 KB `action.sh`, `sysctl` writes, `ro.*` props |
| `Hand-Sanitizer` | Binary-only / Root-only (skipped) | Closed-source 572 KB ELF `system/bin/hand_sanitizer`, `/data/adb/modules/` check & infinite hourly loop |

Run `python3 scripts/build_compatible_zips.py` to generate installable `.zip` archives under `dist/`.
