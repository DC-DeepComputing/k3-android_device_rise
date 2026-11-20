#
# Copyright (C) 2026 DeepComputing (HK) Limited
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, device/rise/spacemit/fml13v05/device.mk)

PRODUCT_NAME := aosp_fml13v05
PRODUCT_DEVICE := fml13v05
PRODUCT_BRAND := DeepComputing
PRODUCT_MODEL := DeepComputing FML13V05
PRODUCT_MANUFACTURER := DeepComputing
