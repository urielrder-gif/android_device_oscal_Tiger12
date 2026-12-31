#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from Tiger12 device
$(call inherit-product, device/oscal/Tiger12/device.mk)

PRODUCT_DEVICE := Tiger12
PRODUCT_NAME := twrp_Tiger12
PRODUCT_BRAND := OSCAL
PRODUCT_MODEL := TIGER 12
PRODUCT_MANUFACTURER := oscal

PRODUCT_GMS_CLIENTID_BASE := android-oscal

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vext_k6789v1_64-user 12 SP1A.210812.016 10426 release-keys"

BUILD_FINGERPRINT := OSCAL/Tiger12_NEU/Tiger12:13/TP1A.220624.014/10426:user/release-keys
