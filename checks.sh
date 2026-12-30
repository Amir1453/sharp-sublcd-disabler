# SPDX-License-Identifier: GPL-3.0-or-later
# Scope the mask to Sharp's OEM SubLCD application on the SH-03L.
TARGET=/oem/app/com.nextfp.android.util.sublcd
STOCK_APK=$TARGET/com.nextfp.android.util.sublcd.apk

is_target() {
    [ "$(getprop ro.product.model)" = SH-03L ] &&
        [ "$(tr -d '\000' </proc/device-tree/model)" = sharp-qd26 ] &&
        [ -d "$TARGET" ] && [ "$(readlink -f "$TARGET")" = "$TARGET" ]
}
