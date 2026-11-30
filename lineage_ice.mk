#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Low-RAM device configuration
$(call inherit-product, build/make/target/product/go_defaults_512.mk)

# Storage and system features
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Use the low-memory allocator on this 2 GB device, including userdebug builds.
MALLOC_LOW_MEMORY := true

# Use profile-guided preoptimization to reduce first-boot compilation work.
PRODUCT_DEX_PREOPT_DEFAULT_COMPILER_FILTER := speed-profile

# BoardConfig.mk is loaded after product makefiles; set this early for inherited device makefiles.
BOARD_SHIPPING_API_LEVEL := 30
PRODUCT_SHIPPING_API_LEVEL := 31

# Inherit from ice device
$(call inherit-product, device/xiaomi/ice/device.mk)

# Set Lineage specific identifier for Android Go enabled products
PRODUCT_TYPE := go

# Inherit mini common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_mini_phone.mk)

# Device identifiers
PRODUCT_NAME := lineage_ice
PRODUCT_DEVICE := ice
PRODUCT_BRAND := Redmi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 220733SH

PRODUCT_SYSTEM_NAME := ice
PRODUCT_SYSTEM_DEVICE := ice

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 12 SP1A.210812.016 V13.0.18.0.SGMEUXM release-keys"

BUILD_FINGERPRINT := "Redmi/ice_global/ice:12/SP1A.210812.016/V13.0.18.0.SGMEUXM:user/release-keys"

-include vendor/lineage-priv/keys/keys.mk
