#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/oscal/tiger12/device.mk)

PRODUCT_DEVICE := tiger12
PRODUCT_NAME := twrp_tiger12
PRODUCT_BRAND := OSCAL
PRODUCT_MODEL := TIGER 12
PRODUCT_MANUFACTURER := oscal

PRODUCT_GMS_CLIENTID_BASE := android-oscal

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vext_k6789v1_64-user 12 SP1A.210812.016 10426 release-keys"

BUILD_FINGERPRINT := OSCAL/tiger12_NEU/tiger12:13/TP1A.220624.014/10426:user/release-keys

# OrangeFox Recovery Flags
OF_MAINTAINER := urielrder-gif
OF_USE_MAGISKBOOT := 1
OF_USE_MAGISKBOOT_FOR_ALL_PATCHES := 1
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_SKIP_MULTIUSER_FOLDERS_BACKUP := 1
OF_SCREEN_H := 2460
OF_STATUS_H := 100
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_CLOCK_POS := 1
OF_ALLOW_DISABLE_NAVBAR := 0

# Force build vendor_boot image in minimal recovery manifest
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true
