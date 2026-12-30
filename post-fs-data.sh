# SPDX-License-Identifier: GPL-3.0-or-later
MODDIR=${0%/*}
[ ! -e "$MODDIR/disable" ] && [ ! -e "$MODDIR/remove" ] || exit 0
. "$MODDIR/checks.sh" || exit 0
is_target && [ -f "$STOCK_APK" ] || exit 0
# Android scans /oem after this stage. Hide only the app directory for this boot.
mount -t tmpfs -o ro,nosuid,nodev,noexec,size=4k,mode=0755 sublcd_disabler "$TARGET"
