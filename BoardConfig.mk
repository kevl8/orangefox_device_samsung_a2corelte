DEVICE_PATH := device/samsung/a2corelte

# Values below come from the stock SM-A260F recovery.img/boot.img
# (A260FXXSEAUJ1, Android 8.1.0, build 2021-10-04).
TARGET_BOOTLOADER_BOARD_NAME := universal7870_go
TARGET_BOARD_PLATFORM := exynos5
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Userspace is 32-bit ARM (zygote32, no lib64); the kernel is an arm64 Image (3.18.91)
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a   # Android 12 requires armv8-a for 32-bit ARM too
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_SMP := true
TARGET_KERNEL_ARCH := arm64
TARGET_USES_64_BIT_BINDER := true

# Boot image header (Samsung, header v0, page 2048, DTBH dt.img appended)
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_SECOND_OFFSET := 0x00f00000
BOARD_TAGS_OFFSET := 0x00000100
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_CMDLINE := androidboot.selinux=permissive
BOARD_MKBOOTIMG_ARGS := --kernel_offset $(BOARD_KERNEL_OFFSET) --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --second_offset $(BOARD_SECOND_OFFSET) --tags_offset $(BOARD_TAGS_OFFSET) --dt $(DEVICE_PATH)/prebuilt/dt.img
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_CUSTOM_BOOTIMG_MK := $(DEVICE_PATH)/bootimg.mk

# Partitions: TODO - exact sizes must come from the device (cat /proc/partitions)
# BOARD_RECOVERYIMAGE_PARTITION_SIZE := ??
BOARD_FLASH_BLOCK_SIZE := 131072
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_COPY_OUT_VENDOR := vendor

# TWRP
RECOVERY_VARIANT := twrp
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/etc/twrp.fstab
TW_THEME := portrait_hdpi   # OrangeFox ships no portrait_mdpi ui.xml; hdpi scales down
TARGET_SCREEN_WIDTH := 540
TARGET_SCREEN_HEIGHT := 960
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"      # TODO verify on device
RECOVERY_SDCARD_ON_DATA := true
TW_INCLUDE_CRYPTO := true                          # userdata is f2fs + forceencrypt=footer (FDE)
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_MAX_BRIGHTNESS := 255                           # TODO verify max_brightness
TW_DEFAULT_BRIGHTNESS := 162
TW_NO_REBOOT_BOOTLOADER := true
TW_HAS_DOWNLOAD_MODE := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXTRA_LANGUAGES := true
TW_USE_NEW_MINADBD := true
TARGET_USES_LOGD := true

# OrangeFox (UNTESTED; verify variable names against the chosen fox_* branch)
OF_MAINTAINER := kevl8
FOX_VERSION := R0
OF_SCREEN_H := 960
OF_STATUS_H := 40
OF_USE_GREEN_LED := 0
FOX_USE_BASH_SHELL := 1
FOX_ASH_IS_BASH := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
