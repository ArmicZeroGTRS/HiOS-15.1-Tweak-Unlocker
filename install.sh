SKIPMOUNT=false
PROPFILE=true
POSTFSDATA=true
LATESTARTSERVICE=true
print_modname() {
  ui_print "=============================="
  ui_print "             HTU
  ui_print "   HiOS 15.1 Tweak Unlocker 
  ui_print "        @ArmicZeroGTRS
  ui_print "=============================="
}
on_install() {
  ui_print "- Extracting system overlay..."
  unzip -o "$ZIPFILE" 'system/*' -d "$MODPATH" >&2
}
set_permissions() {
  set_perm_recursive "$MODPATH" 0 0 0755 0644
}
