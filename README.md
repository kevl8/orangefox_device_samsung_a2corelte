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
1. DONE: RECOVERY partition is 38912 KB (39,845,888 bytes), BOOT is 32768 KB; measured on the device.
2. Pixel format, max brightness, MTP/ADB behaviour: verify by testing.
3. FDE decryption (Trustonic/mdfpp keymaster) may not work; needs testing.
4. Build with the TWRP (or OrangeFox) minimal manifest, then flash with Odin (AP slot).

## Partition table (from `adb shell cat /proc/partitions`, SM-A260F)
RECOVERY=mmcblk0p11 38912 KB, BOOT=mmcblk0p10 32768 KB, DTBO=p16 2048 KB, SYSTEM=p18 1376256 KB, VENDOR=p19 180224 KB,
CACHE=p21 40960 KB, USERDATA=p26 ~13 GB. The first OrangeFox 12.1 build is 36.6 MB, which fits RECOVERY (39.8 MB) with ~3 MB spare.

## Update: the phone runs H-KERNEL, not the stock kernel
The installer you supplied (H-VENDOR A2 CORE v1.2, "by FAISAL") flashes **H-KERNEL V-1 (3.18.91)** to BOOT and replaces VENDOR,
for an Android 10 ARM32 GSI. `twrp_hotfix` also uses H-KERNEL (differs from boot.img's kernel by 2 bytes). My first build used the
*older stock* kernel + 2-DTB dt.img (firmware SRPSB19D014) and the phone refused it. `prebuilt/kernel` and `prebuilt/dt.img`
are now taken from the H-KERNEL boot.img (1 DTB, rev00, identical to the one in twrp_hotfix). UNTESTED.
Reference images: `stock_hkernel/boot_hkernel.img`, `stock_hkernel/twrp_hotfix_recovery.img` (Omni 9, arm64 userspace).
