#
# Copyright (C) 2026
#
# SPDX-License-Identifier: Apache-2.0
#

# 64-bit only
ZYGOTE_FORCE_64 := true

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)

TARGET_ENABLE_BLUR := false

$(call inherit-product, device/xiaomi/rothko/device.mk)

# PixelOS
$(call inherit-product, vendor/aosp/config/common_full_phone.mk)

PRODUCT_NAME := pixelos_rothko
PRODUCT_DEVICE := rothko
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2407FPN8EG

PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.marketname=Xiaomi 14T Pro

PRODUCT_SYSTEM_NAME := rothko
PRODUCT_SYSTEM_DEVICE := rothko

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="rothko-user 16 BP2A.250605.031.A3 OS3.0.302.0.WNNTWXM release-keys" \
    DeviceName=rothko \
    DeviceProduct=rothko

BUILD_FINGERPRINT := Xiaomi/rothko/rothko:16/BP2A.250605.031.A3/OS3.0.302.0.WNNTWXM:user/release-keys

TARGET_SCREEN_WIDTH := 1220
TARGET_SCREEN_HEIGHT := 2712
TARGET_HAS_UDFPS := true
