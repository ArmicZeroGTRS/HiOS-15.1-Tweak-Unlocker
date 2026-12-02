# HiOS 15.1 Tweak Unlocker

A lightweight KernelSU / Magisk module designed to unlock hidden features, system animations, and performance tweaks on **HiOS 15.1** without bundling heavy APK bloat or full `/system` overlays.

## Module Contents

- **`META-INF/com/google/android/`**
  - `updater-script`: Standard `#MAGISK` marker indicating a Magisk/KernelSU flashable ZIP.
  - `update-binary`: Standard Android installer binary/script that executes the module installation.
- **`module.prop`**
  Defines the module's identity and metadata (`id=Transsos15Ultra`, `name=Transsos 15 Ultra`, `version=FinalV2`, `versionCode=2`, `author=rasel`, and `description`) displayed in KernelSU Manager or Magisk Manager.
- **`install.sh`**
  Controls the installation flow: enables `PROPFILE=true`, `POSTFSDATA=true`, and `LATESTARTSERVICE=true` (`SKIPMOUNT=false`), prints the module banner (`print_modname`), extracts `system/*` if present (`on_install`), and sets recursive permissions (`0755` / `0644`).
- **`post-fs-data.sh`**
  Runs during the early `post-fs-data` boot stage. It sources `const.sh` for emoji font bind-mounting if bundled and applies core animation/display properties via `resetprop`:
  - `ro.transsion_async_animation_support 1`
  - `ro.keyguard_light_on_off_screen_anim 1`
  - `ro.vendor.pq.mtk_video_transition 1`
  - `persist.sys.bootanim.play_sound 1`
- **`deepsleep`**
  A background power-management script that continuously checks screen state (`dumpsys window | grep "mScreenOn" | grep "false"`). When the screen is off, it writes to `/sys/power/state` (`disk`), `/sys/power/wake_lock` (`temporary`), `/sys/power/pm_freeze_timeout` (`100`), and `/sys/power/wakeup_count` (`0`) to push the device into deep sleep.
- **`common/`**
  - **`common/system.prop`**: Core property overrides (`key=value`, 136 properties) that unlock hidden HiOS 15.1 features (detailed in the tables below).
  - **`common/post-fs-data.sh`**: Runs `fstrim -v` on key partitions (`/cache`, `/system`, `/vendor`, `/data`, `/preload`, `/product`, `/metadata`, `/odm`, `/data/dalvik-cache`) during early boot to maintain storage performance.
  - **`common/service.sh`**: Minimal `late_start` service script placeholder (`MODDIR=${0%/*}`).
- **`LICENSE`**
  Apache License 2.0 governing the distribution and modification of this module.

---

## `common/system.prop` Property Reference

### 1. Display, ROM Identity & Navigation
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `debug.graphics.game_default_frame_rate.disabled` | `true` | Disables the default 60Hz frame rate cap in games |
| `ro.build.display.id` | `15.2.1 Ultra` | System display version identifier |
| `ro.tranos.version` | `15.2.1 Ultra` | Transsion OS version |
| `ro.tranos.build.version` | `15.2.1 Ultra` | Transsion OS build version |
| `ro.tranos_hidenavigationbar_support` | `1` | Enables hide navigation bar option |
| `ro.os_hide_gesture_navigation_bar_support` | `1` | Enables hide gesture bar option |
| `ro.tran_ultrasound_elliptic_support` | `1` | Enables ultrasonic / fingerprint sensor support |

### 2. System & Launcher Animations
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.transsion_remote_anim_support` | `1` | Enables remote animations |
| `ro.transsion_disable_launcher_unlock_support` | `1` | Allows disabling launcher unlock animation |
| `ro.transsion_enable_lite_launcher_unlock_support` | `1` | Enables lite launcher unlock animation |
| `ro.transsion_unlock_mode_support` | `3` | Unlock animation mode (level 3) |
| `ro.transsion_launch_start_exit_support` | `3` | App launch/exit animation (level 3) |
| `ro.product.multitask_anim_arc.support` | `1` | Arc animation during multitasking |
| `ro.os.tran_folder_close_interrupt` | `1` | Interruptible folder-close animation |
| `ro.transsion_launcher_gaussian_blur_support` | `2` | Launcher Gaussian blur (level 2) |
| `ro.sys.new_launcher_interrupt_animation_support` | `1` | New launcher interrupt animation support |
| `ro.transsion_power_keyguard_animation_support` | `3` | Power button keyguard animation (level 3) |
| `ro.transsion_recent_animation_support` | `3` | Recent apps animation (level 3) |
| `ro.transsion_async_animation_support` | `0` | Disabled in initial prop (re-enabled in `post-fs-data.sh`) |
| `ro.product.trandreamanimation.support` | `1` | AOD / Dream animation support |
| `ro.transsion.power_keyguard_animation.model` | `3` | Power keyguard animation model |
| `ro.transsion.recent_animation.model` | `3` | Recent apps animation model |

### 3. SurfaceFlinger, Graphics & Blur
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.surface_flinger.max_frame_buffer_acquired_buffers` | `3` | Enables triple buffering in SurfaceFlinger |
| `ro.surface_flinger.use_content_detection_for_refresh_rate` | `false` | Disables automatic content-based refresh rate switching |
| `ro.surface_flinger.supports_background_blur` | `1` | Enables SurfaceFlinger background blur |
| `debug.sf.hw` | `1` | Hardware acceleration for SurfaceFlinger |
| `debug.egl.hw` | `1` | Hardware acceleration for EGL rendering |
| `debug.sf.latch_unsignaled` | `1` | Reduces frame latency in SurfaceFlinger |
| `debug.sf.show_background` | `true` | Shows background layer in SurfaceFlinger |
| `ro.tran.effectengine.dynamicblur.support` | `1` | Enables EffectEngine dynamic blur |
| `ro.os.recent.blur` | `1` | Enables blur effect in recent apps |

### 4. Dalvik VM & Power Management
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `dalvik.vm.heapstartsize` | `8m` | Initial app heap size |
| `dalvik.vm.heapgrowthlimit` | `384m` | Standard app heap growth limit |
| `dalvik.vm.heapsize` | `768m` | Maximum heap size for `largeHeap` apps |
| `dalvik.vm.heaptargetutilization` | `0.7` | Target heap memory utilization (70%) |
| `dalvik.vm.heapminfree` | `512k` | Minimum free memory before GC |
| `dalvik.vm.heapmaxfree` | `8m` | Maximum free memory before shrinking heap |
| `pm.sleep_mode` | `1` | Enables power-saving sleep mode |
| `logcat.live` | `disable` | Disables live logcat logging |

### 5. AI Core, Dialer, Note & Sound Recorder
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.aicore.offline_llm_support` | `1` | Offline LLM support in AI Core |
| `ro.tran.aipowerlab.support` | `1` | AI Power Lab support |
| `ro.os_ask_ai.support` | `1` | Ask AI feature |
| `ro.os.ai_reasure_box.support` | `1` | AI Treasure Box feature |
| `ro.os.dialer_ai_auto_answer` | `1` | AI-based auto-answer in Dialer |
| `ro.sys.tran.ai_subtitles_support` | `1` | System AI subtitles |
| `ro.tran.ai_wave_anim.support` | `1` | AI wave animation |
| `ro.os.dialer_ai_summary` | `1` | AI call summary in Dialer |
| `ro.os_social_turbo_call_summary` | `1` | AI call summary in Social Turbo |
| `ro.os_dynamicbar_ai_translation_support` | `1` | AI translation in Dynamic Bar |
| `ro.os_ai_notification_summary_sr_sa_0003_001_support` | `1` | AI notification summary |
| `ro.os_note_ai_bg_support` | `1` | AI background in Notes app |
| `ro.os_note_ai_draw_support` | `1` | AI drawing in Notes app |
| `persist.tran.ai.net.support` | `1` | AI network support |
| `persist.tran.ai.net.ui_auto.support` | `1` | AI network UI automation |
| `ro.tran.ai.key.support` | `1` | AI shortcut/key support |
| `ro.sys.tran.aiphone_summary_support` | `true` | AI Phone summary support |
| `ro.sys.tran.aiphone_support` | `true` | Core AI Phone support |
| `ro.os_soundrecorder_speech_support` | `1` | Speech transcription in Sound Recorder |
| `ro.os_soundrecorder_summary_support` | `1` | Recording summary in Sound Recorder |
| `ro.sys.tran.aicore_llm_support` | `1` | System AI Core LLM support |

### 6. Dynamic Bar, Dock, Flash Call & Gallery AI
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.os.tran_hide_status_bar_for_land_recent` | `1` | Hides status bar in landscape recent apps |
| `ro.os_dynamic_bar_resident_plane_support` | `1` | Persistent Dynamic Bar plane support |
| `ro.os.tran_hotseat_background` | `1` | Dock/hotseat background support |
| `tr_dialer.flashcall.switch.mode.model` | `1` | Flash Call switch mode in Dialer |
| `ro.tran_flash_call.support` | `1` | Enables Flash Call feature |
| `ro.gallery.soft.player.support` | `1` | Lightweight media player in Gallery |
| `ro.gallery.ext.image.support` | `1` | Extended image format support |
| `ro.gallery.eraser.v2.support` | `1` | AI Eraser v2 in Gallery |
| `ro.gallery.shadow.enhance.support` | `1` | AI shadow enhancement |
| `ro.gallery.group.enhance.support` | `1` | AI group photo enhancement |
| `ro.imgaieng.photoenhance.platform` | `G99` | AI photo enhance platform profile (Helio G99) |
| `tr_gallery.live.support` | `1` | Live Photo support in Gallery |

### 7. Battery Hub
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.tran_battery_health_support` | `1` | Displays battery health status |
| `ro.tran_battery.full_scene_bypass_charging.feature.support` | `1` | Full-scene bypass charging |
| `ro.tran_battery.shutdown_emergency.feature.support` | `1` | Emergency shutdown reserve feature |
| `ro.tran_battery_warning_hint_off` | `0` | Keeps battery warning hints enabled |
| `ro.transsion.laydown_screenoff_support` | `1` | Auto screen-off when device is laid down |

### 8. Game Space, Gaming Engine & Performance
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.os_game_gt.support` | `1` | Game GT feature |
| `ro.os_game_pova.support` | `1` | Pova-series Game Space features |
| `ro.os_game_changer.support` | `1` | Voice/Game Changer |
| `ro.os_game_et_engine.support` | `1` | ET Engine for gaming |
| `ro.os_game_hot.support` | `1` | Game thermal management |
| `ro.os_game_enhancement_support` | `1` | General game performance enhancement |
| `ro.os_game_memory_management.support` | `1` | Game-specific RAM management |
| `ro.os_game_network_acceleration.support` | `1` | Network acceleration while gaming |
| `ro.os_game_tp_optimization.support` | `1` | Touch panel optimization |
| `ro.os_game_tp_esports10/20/30.support` | `1` | Esports touch sensitivity profiles (10/20/30) |
| `ro.os_game_fps_and_refresh_rate.support` | `1` | FPS & refresh rate control in Game Space |
| `ro.os_game_frame_game_interpolation.support` | `1` | Game frame interpolation |
| `ro.os_game_frame_video_interpolation.support` | `1` | Video frame interpolation |
| `ro.os_game_graphic_hdr.support` | `1` | HDR graphics support |
| `ro.os_game_ray_tracing.support` | `1` | Ray Tracing option in Game Space |
| `ro.os_game_reverse_color.support` | `1` | Reverse color feature |
| `ro.os_game_barrage_support` | `1` | Floating bullet notifications (barrage) |
| `ro.os_game_bypass_charging_support` | `1` | Bypass charging inside Game Space |
| `ro.os_game_hide_icon.support` | `1` | Hide game icon option |
| `ro.os_game_magic_voice.support` | `1` | Magic Voice changer |
| `ro.os_game_anti_interference.support` | `1` | Anti-interference mode |
| `ro.os_game_anti_accidental.support` | `1` | Accidental touch prevention |
| `ro.os_game_intelligent_framing.support` | `1` | Intelligent framing |
| `ro.os_game_space_user_center.support` | `1` | Game Space user center |
| `ro.os_game_noti_list.support` | `1` | Game notification list |
| `ro.os_game_flex_button.support` | `1` | Flexible game button |
| `ro.os_game_shoulder_key_support` | `1` | Shoulder key / trigger support |
| `ro.os_game_magnetic_fan.support` | `1` | Magnetic cooling fan support |
| `ro.os_game_esportsvirtualctrl.support` | `1` | Esports virtual controller |
| `ro.os.game_ai_strategy.support` | `1` | In-game AI strategy |
| `ro.os.game_light_not.support` | `1` | Game notification light effects |
| `ro.tran.game_guard.support` | `1` | Game Guard |
| `ro.tran.game_e_sport_mode.support` | `1` | Esports mode |
| `ro.tran_comm_game_engine_v2.support` | `1` | Communication Game Engine v2 |
| `ro.tran_cellular_game_engine_v2.support` | `1` | Cellular Game Engine v2 |
| `ro.vendor.mtk_gwsd_support` | `1` | MediaTek Dual SIM Game Mode (GWSD) |
| `ro.tran_enhanced_gwsd_support` | `1` | Enhanced GWSD |
| `ro.tran_power_metrics_support` | `1` | Gaming power metrics |
| `ro.tran_graphics.smoothcorner.feature.config` | `1` | Smooth corner graphics |
| `ro.tran_high_temperature_fps.support` | `1` | High-temperature FPS management |
| `sys.trancare.performance` | `1` | TranCare performance optimization |
| `sys.trancare.performance.latency` | `1` | TranCare latency optimization |

### 9. Social Turbo & Audio
| Property | Value | Purpose |
| :--- | :--- | :--- |
| `ro.os_social_turbo_record` | `1` | Call recording in Social Turbo |
| `ro.os_social_turbo_soundchange` | `1` | Voice changer in Social Turbo |
| `ro.os_social_turbo_disable_soundchange_80` | `0` | Keeps voice changer enabled |
| `ro.os_social_turbo_translator` | `1` | Translator in Social Turbo |
| `ro.os_social_turbo_beauty_default_off` | `1` | Beauty filter off by default |
| `ro.os_social_turbo_makeup` | `1` | Makeup filter in Social Turbo |
| `ro.tran_aiphone_sound_tecno_support` | `true` | Tecno AI Phone sound support |
| `ro.ktv.mode.support` | `true` | Karaoke (KTV) mode support |
| `ro.audio.monitorRotation` | `1` | Adjusts audio channels with screen rotation |
| `persist.audio.hires.enabled` | `true` | Enables Hi-Res Audio |
| `persist.audio.direct.enable` | `true` | Enables direct audio output |
| `persist.vendor.audio.hires.enabled` | `true` | Vendor-level Hi-Res Audio |
| `media.audio_hal.support_hires` | `true` | Audio HAL Hi-Res support |
| `ro.tran_video_event_tracking.support` | `1` | Video event tracking |
| `ro.vendor.tran.audio_event_tracking.support` | `1` | Vendor audio event tracking |

---

## Requirements

- Rooted device running **HiOS 15.1**
- **KernelSU** or **Magisk**

## Installation

1. Download `HiOS_15.1_Tweak_Unlocker.zip` from the Releases page.
2. Flash the ZIP via KernelSU Manager or Magisk Manager.
3. Reboot your device.

## License

Licensed under the [Apache License 2.0](LICENSE).
