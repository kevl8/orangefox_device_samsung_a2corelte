# OrangeFox (and TWRP) device tree: Samsung Galaxy A2 Core (SM-A260F, a2corelte)

**Status: UNBUILT AND UNTESTED.** Generated from the stock SM-A260F `boot.img` / `recovery.img`
(A260FXXSEAUJ1, Android 8.1.0 Go). Nothing here has run on a device.

## Facts read from the stock images
- Kernel: Linux 3.18.91, arm64 `Image`, 16,255,088 bytes, uncompressed. Userspace: 32-bit ARM (zygote32).
- Header: page 2048, base 0x10000000, kernel +0x8000, ramdisk +0x1000000, second +0xf00000, tags +0x100.
- dt.img: Samsung DTBH container, 2 DTBs ("A2 Core LTE MEA OPEN 00" / "02").
- cmdline: `androidboot.selinux=permissive`. Footer: `SEANDROIDENFORCE` + 528 bytes of Samsung signature.
- /data: f2fs, `forceencrypt=footer` (FDE). Partitions under `/dev/block/platform/13540000.dwmmc0/by-name/`.
- Panel backlight: `/sys/class/backlight/panel0-backlight/brightness`. No vbmeta in the images.

## TODO (needs device or more data)
1. Real partition sizes (`cat /proc/partitions`, or the PIT) -> BOARD_RECOVERYIMAGE_PARTITION_SIZE.
2. Pixel format, max brightness, MTP/ADB behaviour: verify by testing.
3. FDE decryption (Trustonic/mdfpp keymaster) may not work; needs testing.
4. Build with the TWRP (or OrangeFox) minimal manifest, then flash with Odin (AP slot).
