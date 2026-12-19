# OrangeFox product definition (same device tree as TWRP)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
ifneq ($(wildcard vendor/twrp/config/common.mk),)
$(call inherit-product, vendor/twrp/config/common.mk)
else
$(call inherit-product, vendor/omni/config/common.mk)
endif
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_NAME := fox_a2corelte
PRODUCT_DEVICE := a2corelte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A260F
PRODUCT_MANUFACTURER := samsung
