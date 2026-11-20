# SpacemiT K3 / DeepComputing FML13V05 — Android 17 BSP add-on

This directory adds an AOSP product for the **DeepComputing FML13V05**
mainboard (Framework Laptop 13 chassis, SKU FRANHQ0001) to the RISE Android 17
K3 BSP. It deliberately reuses the complete SoC bring-up from
`device/rise/spacemit/k3` and changes only the board identity and the storage
boot path.

| Board | SoC | `compatible` | Bootloader media | Android media |
|---|---|---|---|---|
| FML13V05 | K3 / x100 | `deepcomputing,fml13v05`, `spacemit,k3` | QSPI FLASH | **UFS 3.1 on `ufshc@c0e00000`** |

## What is added

- lunch target: `aosp_fml13v05-trunk_staging-userdebug`
- `PRODUCT_DEVICE=fml13v05`, `androidboot.hardware=fml13v05`,
  `androidboot.fstab_suffix=fml13v05`
- `androidboot.boot_devices=soc/c0e00000.ufshc`; `ufs-spacemit.ko` is loaded
  from `vendor_boot` before first-stage mount
- board fstab/init reuse the same by-name GPT layout as Pico-ITX

## Kernel side (required)

The prebuilt kernel distribution must contain `k3-deepcomputing-fml13v05.dtb`
in `device/rise/spacemit/kernel/mainline/`. The board DTS enables:

- the P1 PMIC regulator tree on `i2c8`, UART0, DP1 and USB2/USB3 nodes;
- `&sdcard`: `broken-cd`, 4-bit, `vqmmc-supply = <&aldo1>`, UHS SDR25/50/104,
  no `vmmc-supply` (card VDD is a fixed always-on p3v3 rail);
- `&ufshc { status = "okay"; }` for the UFS boot path (integrated M-PHY, no
  separate PHY node; `ufs-spacemit.ko` supplies the host glue).

Kleaf target: the board DTB is part of the `spacemit_k3_dist` output via
`devices/rise/spacemit/spacemit_soc/BUILD.bazel`.

## Bootloader status

The shipped RISE K3 bootloader flow targets SPI-NOR + UFS and explicitly
rejects SD-card installation (`--sdcard` fails), which matches this product's
storage layout.

## Build

```sh
cd <workspace>/aosp
export OUT_DIR=out-fml13v05
source build/envsetup.sh
lunch aosp_fml13v05-trunk_staging-userdebug
m
```
