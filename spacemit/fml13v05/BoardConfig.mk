#
# Copyright (C) 2026 DeepComputing (HK) Limited
#
# SPDX-License-Identifier: Apache-2.0
#
# Board config for the DeepComputing FML13V05 (Framework Laptop 13 mainboard).
# The SoC-level configuration is shared with the RISE K3 Pico-ITX product; only
# the board identity (fstab/init selection) differs.  Storage is UFS, the same
# as on Pico-ITX.
#

include device/rise/spacemit/k3/BoardConfig.mk

# ---------------------------------------------------------------------------
# Storage: UFS 3.1 (ufshc@c0e00000)
# ---------------------------------------------------------------------------
# The inherited Pico-ITX board config already points first-stage init at the
# UFS controller and loads ufs-spacemit.ko from vendor_boot.  Restate both
# explicitly so this board stays correct even if the Pico-ITX default changes.
# Linux names the platform device c0e00000.ufshc (node base name from k3.dtsi),
# so the by-name symlinks live under
# /dev/block/platform/soc/c0e00000.ufshc/by-name/*.
BOARD_BOOTCONFIG := $(filter-out androidboot.boot_devices=%,$(BOARD_BOOTCONFIG))
BOARD_BOOTCONFIG += androidboot.boot_devices=soc/c0e00000.ufshc
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := \
    $(KERNEL_MODULES_PATH)/ramdisk/spacemit-ccu.ko \
    $(wildcard $(KERNEL_MODULES_PATH)/ramdisk/ufs-spacemit.ko) \
    $(filter-out %/spacemit-ccu.ko %/ufs-spacemit.ko,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES))

# ---------------------------------------------------------------------------
# Board identity: selects init.<hardware>.rc and fstab.<suffix>
# ---------------------------------------------------------------------------
BOARD_BOOTCONFIG := $(filter-out androidboot.hardware=%,$(BOARD_BOOTCONFIG))
BOARD_BOOTCONFIG := $(filter-out androidboot.fstab_suffix=%,$(BOARD_BOOTCONFIG))
BOARD_BOOTCONFIG += androidboot.hardware=fml13v05
BOARD_BOOTCONFIG += androidboot.fstab_suffix=fml13v05

TARGET_RECOVERY_FSTAB_GENRULE := gen_fstab_fml13v05

# FML13V05 uses the same K3 GPU, Wi-Fi/BT and USB peripherals as Pico-ITX;
# TARGET_BOARD_PLATFORM/TARGET_BOOTLOADER_BOARD_NAME stay "k3".
