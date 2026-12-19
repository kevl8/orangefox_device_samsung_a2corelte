# OrangeFox product definition (same device tree as TWRP)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/omni/config/common.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_NAME := fox_a2corelte
PRODUCT_DEVICE := a2corelte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A260F
PRODUCT_MANUFACTURER := samsung
