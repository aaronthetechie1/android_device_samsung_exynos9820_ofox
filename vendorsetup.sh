#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 The TWRP Open Source Project
# Copyright (C) 2026 OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# For building with minimal manifest
export ALLOW_MISSING_DEPENDENCIES=true

# OrangeFox build flags (Exynos 9820 / 9825)
export OF_USE_LZMA_COMPRESSION=1
export OF_USE_MAGISKBOOT=1
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export FOX_ENABLE_APP_MANAGER=1
export OF_MAINTAINER="${OF_MAINTAINER:-aaronthetechie1}"

# Display and cutout scaling (1080p theme coordinates)
# Both 1080x2280 and 1440x3040 panels map to 2280 theme height.
export OF_SCREEN_H=2280
export OF_STATUS_H=144
export OF_HIDE_NOTCH=0
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=155
export OF_CLOCK_POS=0

# Flashlight (Samsung s2mpb02 direct sysfs node; requires patches/0002-*)
export OF_FLASHLIGHT_ENABLE=1
export OF_FL_PATH1="/sys/class/camera/flash/rear_flash"

# /data decryption is not implemented in this tree
export OF_SKIP_FBE_DECRYPTION=1
