LOCAL_PATH := $(call my-dir)
ifneq ($(filter aio_otfp, $(TARGET_DEVICE)),)
include $(CLEAR_VARS)

LOCAL_SRC_FILES := \
	GraphicBufferExtra.cpp \
	GraphicBufferExtra_hal.cpp

LOCAL_C_INCLUDES := \
	$(LOCAL_PATH)/include

LOCAL_SHARED_LIBRARIES := \
	libhardware \
	libcutils \
	libutils

LOCAL_MODULE := libgralloc_extra

LOCAL_CFLAGS += -Wno-error -Wno-uninitialized -Wno-parentheses
LOCAL_CFLAGS += -Wno-error -Wno-format -Wno-unused-parameter -Wno-sign-compare
LOCAL_CPPFLAGS += -Wno-error -Wno-format -Wno-unused-parameter
include $(BUILD_SHARED_LIBRARY)
endif
