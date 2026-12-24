#!/bin/sh
# Patch the lmi device tree with extra OrangeFox features and version label.
set -e
f="$1"
[ -f "$f" ] || { echo "missing $f"; exit 1; }
sed -i '/^[[:space:]]*export FOX_VERSION=/d' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export OF_DEFAULT_KEYMASTER_VERSION=4.1' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export FOX_MAINTAINER_PATCH_VERSION=3' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export FOX_USE_MISANS_FONTS=1' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export FOX_NO_BLANK_DT2W=1' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export FOX_ENABLE_APP_MANAGER=1' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export OF_NO_RELOAD_AFTER_DECRYPTION=1' "$f"
sed -i '/^[[:space:]]*export OF_MAINTAINER=/a export OF_DEFAULT_TIMEZONE="CST-8"' "$f"
grep -nE 'FOX_VERSION|OF_DEFAULT_KEYMASTER_VERSION|FOX_MAINTAINER|FOX_USE_MISANS_FONTS|FOX_NO_BLANK_DT2W|FOX_ENABLE_APP_MANAGER|OF_NO_RELOAD_AFTER_DECRYPTION|OF_DEFAULT_TIMEZONE' "$f"
