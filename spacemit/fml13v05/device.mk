#
# Copyright (C) 2026 DeepComputing (HK) Limited
#
# SPDX-License-Identifier: Apache-2.0
#

# Reuse the complete SoC bring-up from the RISE K3 product: common HALs, Mesa
# GPU stack, Wi-Fi/BT, audio policy, camera firmware and kernel prebuilts.
$(call inherit-product, device/rise/spacemit/k3/device.mk)

# The inherited device.mk also installs fstab.k3/init.k3.rc; they are inert on
# this product because androidboot.hardware=fml13v05 and
# androidboot.fstab_suffix=fml13v05 select the files below instead.

# FML13V05 fstab: same GPT PARTLABEL layout and UFS media as Pico-ITX, kept
# under its own suffix so the board can be reconfigured without touching the
# reference product.
PRODUCT_PACKAGES += \
    fstab.fml13v05 \
    fstab.fml13v05.vendor_ramdisk

# init.k3.rc from the inherited product stays installed under its own name;
# only the board-specific init file selected by ro.hardware is added here.
PRODUCT_COPY_FILES += \
    device/rise/spacemit/fml13v05/init.fml13v05.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.fml13v05.rc

# The Framework mainboard exposes DP through the USB-C dock and has no ES8326
# headphone codec wired in the upstream DTS; the DP audio routing inherited from
# the K3 product is kept as-is.

# NOTE: ro.vendor.hwc.drm.preferred_mode is inherited from the K3 product and
# kept at the validated 1920x1080 value until the FML13V05 DP path (port d,
# 4K@60Hz) has been validated on hardware.

# Board identification for diagnostics.
PRODUCT_VENDOR_PROPERTIES += debug.spacemit.board=fml13v05
