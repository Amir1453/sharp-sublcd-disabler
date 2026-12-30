# SPDX-License-Identifier: GPL-3.0-or-later
[ "$BOOTMODE" = true ] || abort "Install from the Magisk app while Android is running."
. "$MODPATH/checks.sh" || abort "Missing target checks"
is_target || abort "Requires the SH-03L with its stock SubLCD directory"
# Allow an update while the old mask is still mounted.
[ -f "$STOCK_APK" ] || grep -Fq "sublcd_disabler $TARGET tmpfs " /proc/self/mounts ||
    abort "Sharp SubLCD application not found"
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
ui_print "- Sharp's rear-display app will be hidden on reboot."
ui_print "- All stock rear views will disappear, including alerts."
ui_print "- Disable this module and reboot to restore them."
