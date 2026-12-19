LOCAL_PATH := $(call my-dir)
ifeq ($(TARGET_DEVICE),a2corelte)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
