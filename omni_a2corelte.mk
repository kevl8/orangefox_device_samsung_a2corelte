# Product used by the Android 9 (fox_9.0) OrangeFox manifest, which is Omni-based.
ifneq ($(wildcard build/make/target/product/embedded.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
endif
ifneq ($(wildcard vendor/twrp/config/common.mk),)
$(call inherit-product, vendor/twrp/config/common.mk)
else
$(call inherit-product, vendor/omni/config/common.mk)
endif
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_NAME := omni_a2corelte
PRODUCT_DEVICE := a2corelte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A260F
PRODUCT_MANUFACTURER := samsung
