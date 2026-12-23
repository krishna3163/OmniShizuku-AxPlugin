# Batches 35–46 Audit Summary (Entries 201–565 / 565)

All remaining **365** entries in `plugins/` (completing **565 / 565**, 100%) were audited across Draft PRs #8–#18. Original `plugins/` archives remain untouched.

## Newly Added Compatible Plugins (18)

| Batch | PR | Entries | Added Module (`compatible/`) | Source Entry | Key Fixes / Notes |
|---|---|---|---|---|---|
| 35 | #8 | 201–230 | `infinix-optimizer/` | `INFINIX_OPTIMIZER` | Cleaned non-root optimization & backup/restore |
| 35 | #8 | 201–230 | `kxtweaks-safe/` | `KxTweaks_-_AxManager_(No-Root)` | Cleaned safe subset with rollback |
| 35 | #8 | 201–230 | `light-core/` | `LIGHT_C🅾️RE` | Stripped unsafe/obfuscated calls, safe ASCII `id` |
| 36 | #9 | 231–260 | `lowtexyih-lite-skiagl/` | `LOWTEXYÍH_skiagl_LITE_5.1` | Safe SkiaGL renderer backend + rollback |
| 36 | #9 | 231–260 | `lowtexyih-lite-skiavk/` | `LOWTEXYÍH_skiavk_LITE_5.1_(1)` | Safe SkiaVK renderer backend + rollback |
| 37 | #10 | 261–290 | `mlbb-game-overlay/` | `ML90FPS` & `ML_120FPS` | Replaced 36 KB fake `device_config` keys with real `90fps -> 120fps -> off` `game_overlay` toggle |
| 37 | #10 | 261–290 | `lowtexyih-codm-62/` | `LowTexYíH-6.2-CODM-Performance` | Cleaned CODM performance overlay + rollback |
| 38 | #11 | 291–320 | `netguard-x/` | `NetGuardX` | AdGuard DoT Private DNS toggle with backup/restore & API >=28 guard |
| 39 | #12 | 321–350 | `renz-fps-force/` | `RenzFpsForce60-90-120FPS` | Fixed garbled `version=1.0`, missing `versionCode=1`, broken `uninstall.sh`; `60 -> 90 -> 120 -> default` toggle |
| 40 | #13 | 351–380 | `sadpf-adpf/` | `SadpF_(1)` (v2.0, Apache-2.0) | Fixed `versionCode=2`, removed Telegram redirect & blocking loop; safe ADPF hint toggle |
| 41 | #14 | 381–410 | `skiagl-renderer-kzyoo/` | `SkiaGL_Renderer_[_AxM_-_KSU_-_Other_]_1.0` (MIT) | Removed destructive `eval` force-stop-all-apps loop & screen-lock `keyevent 26`; added backup/restore |
| 41 | #14 | 381–410 | `skiavk-renderer-kzyoo/` | `SkiaVK_Renderer_[_AxM_-_KSU_-_Other_]_1.0_(Safefileku)` (MIT) | Removed destructive `eval` force-stop-all-apps loop & screen-lock `keyevent 26`; added backup/restore |
| 42 | #15 | 411–440 | `ultraperf-booster/` | `UltraPerfBooster-No-Root-v3.0` | Stripped `ro.*` props, `dalvik.vm.*` stubs, `kill-all` & blocking daemon; safe Android 12+ performance hint + `device_config` toggle |
| 43 | #16 | 441–470 | `winscale-compat/` | `[AX]Winscale` (Apache-2.0) | Replaced `/system/bin/bc` & Telegram link with pure POSIX math (`100% -> 85% -> 75% -> reset`) |
| 43 | #16 | 441–470 | `bootloop-protector-axm/` | `[NON-ROOT]Bootloop_Protector_AXM` | Safe 3-boot counter guard with numeric validation, `action.sh` reset & cleanup |
| 45 | #17 | 501–530 | `sfrevert-redvel/` | `sfrevert231125` (`RedVelsf`) | Fixed `VersionCode` & 3-line backup bug to proper per-key backup/restore of 17 SurfaceFlinger debug props |
| 45 | #17 | 501–530 | `shizuku-auto-start/` | `shizuku_auto_start` | Fixed invalid `id=1.0` & `versionCode=1.0`; added existence guard for `start.sh` |
| 46 | #18 | 531–565 | `codm-booster-light/` | `ÇODM_BOOSTER£` | Removed conflicting `90/120/144` spam, unreadable `0.40` scale & fake props; safe CODM `game_overlay` (`0.85x, 120 FPS`) + backup/restore |

## Notes
- **Batch 44 (entries 471–500)**: yielded **0** new standalone script plugins (all 30 entries were duplicates, binary-only daemons like `core_policy-v5.0`, corrupt zips, APKs/logs, or unsafe scripts).
- Full per-entry skip/deferral reasons are recorded in each individual Draft PR (#8–#18).
- After merging PRs #8–#18, run `python3 scripts/build_compatible_zips.py` to regenerate installable `.zip` archives under `dist/`.
