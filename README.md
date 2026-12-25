# OrangeFox Recovery Device Tree for Samsung Galaxy S10 / S10+ (Exynos 9820)

Based on [ExtremeXT/android_device_samsung_exynos9820](https://github.com/ExtremeXT/android_device_samsung_exynos9820) (`android-12.1`) and adapted for **OrangeFox Recovery (`fox_12.1` / R12.0)**.

## Supported devices

| Branding Name                      | Model Number        | Internal Codename |
| :--------------------------------- | :------------------ | :---------------- |
| Samsung Galaxy S10 (INTL/Korean)   | SM-G973F / SM-G973N | `beyond1lte`      |
| Samsung Galaxy S10+ (INTL/Korean)  | SM-G975F / SM-G975N | `beyond2lte`      |

## Changes over ExtremeTWRP

- Dropped all non-S10/S10+ targets to keep the tree focused on `beyond1lte` and `beyond2lte`
- Configured OrangeFox `fox_12.1` build flags in `vendorsetup.sh`:
  - `OF_SCREEN_H=2280`, `OF_STATUS_H=144`, `OF_HIDE_NOTCH=0`, `OF_STATUS_INDENT_LEFT=48`, `OF_CLOCK_POS=0`
  - Adaptive `OF_STATUS_INDENT_RIGHT`: `155` for `beyond1lte` (single punch-hole) and `250` for `beyond2lte` (wider dual pill punch-hole)
  - `OF_FLASHLIGHT_ENABLE=1`, `OF_FL_PATH1="/sys/class/camera/flash/rear_flash"`
  - `OF_USE_LZMA_COMPRESSION=1`, `OF_USE_MAGISKBOOT=1`, `OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1`, `FOX_ENABLE_APP_MANAGER=1`
  - `OF_SKIP_FBE_DECRYPTION=1`
- Set `TW_Y_OFFSET := 0` and `TW_H_OFFSET := 0` in both `beyond1lte/BoardConfig.mk` and `beyond2lte/BoardConfig.mk`
- Switched `TARGET_RECOVERY_PIXEL_FORMAT` to `RGBX_8888` in `BoardConfig.mk`
- Set `TW_MAX_BRIGHTNESS := 48600` in `BoardConfig.mk` to match the panel maximum
- Added custom maintainer avatar (`assets/maintainer.png`) and updated credits (`assets/credits.txt`)
- Added two required `bootable/recovery` patches in `patches/` (applied via `./apply_patches.sh`):
  1. `0001-minuitwrp-Use-RGBA_8888-for-Exynos-9820-fbdev.patch` — fixes red/blue colour inversion on Exynos 9820 `fb0`
  2. `0002-gui-Support-direct-sysfs-file-for-OF_FL_PATH1.patch` — allows writing directly to `/sys/class/camera/flash/rear_flash` (Samsung `s2mpb02-led`)

## Kernel source

Prebuilt recovery kernels are sourced from [ExtremeXT/M62-backport](https://github.com/ExtremeXT/M62-backport) (compiled with `--recovery=y`).

## Known limitations

- `/data` decryption is not supported

## Tested on

- **Galaxy S10 (`beyond1lte`, `SM-G973F`):** boot, touch, UI scaling, colours, centred cutout status bar, brightness range, rear flashlight, ADB, MTP gadget, read-only mounts (`system_root`, `vendor`, `product`), battery/thermal sensors, avatar, and credits verified on OrangeFox R12.0 (`fox_12.1`).
- **Galaxy S10+ (`beyond2lte`):** all fixes applied; awaiting on-device testing.

## How to build

1. Sync OrangeFox `fox_12.1` sources using [OrangeFox/sync](https://gitlab.com/OrangeFox/sync):

```bash
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path /path/to/ofox_12.1
```

2. Clone this device tree into `device/samsung/exynos9820`:

```bash
cd /path/to/ofox_12.1
git clone https://github.com/aaronthetechie1/android_device_samsung_exynos9820_ofox.git -b fox_12.1 device/samsung/exynos9820
```

3. Apply the `bootable/recovery` patches and assets:

```bash
./device/samsung/exynos9820/apply_patches.sh
```

4. Build:

```bash
export FOX_BUILD_DEVICE=beyond1lte   # or beyond2lte
export USE_CCACHE=0
source build/envsetup.sh
lunch twrp_beyond1lte-eng            # or twrp_beyond2lte-eng
mka recoveryimage
```

The output images (`OrangeFox-R12.0-Unofficial-<device>.img`, `.img.tar` for Odin, and `.zip`) will be placed in `out/target/product/<device>/`.

## Credits

- [aaronthetechie1](https://github.com/aaronthetechie1) — OrangeFox R12.0 maintainer
- [ExtremeXT](https://github.com/ExtremeXT/android_device_samsung_exynos9820) — ExtremeTWRP base device tree and recovery kernel
- [OrangeFox Recovery Project](https://gitlab.com/OrangeFox)
