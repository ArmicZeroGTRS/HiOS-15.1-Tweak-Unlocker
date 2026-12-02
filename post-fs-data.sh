#!/system/bin/sh
BASE_DIR="${0%/*}"
EMOJI_TTF=$(find "$BASE_DIR/system/fonts" -type f -name "*.ttf" 2>/dev/null | head -n 1)
. "$BASE_DIR/const.sh"
bind_emoji_fonts() {
  for target_font in $VARIANTS; do
    local sys_path="/system/fonts/$target_font"
    if [ -f "$sys_path" ]; then
      mount -o bind "$EMOJI_TTF" "$sys_path"
      chmod 644 "$sys_path"
    fi
  done
}
bind_emoji_fonts
resetprop ro.transsion_async_animation_support 1
resetprop ro.keyguard_light_on_off_screen_anim 1
resetprop ro.vendor.pq.mtk_video_transition 1
resetprop persist.sys.bootanim.play_sound 1
