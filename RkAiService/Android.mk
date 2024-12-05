###############################################################################
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := RkAiService
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_BUILT_MODULE_STEM := package.apk
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := platform
LOCAL_SRC_FILES := $(LOCAL_MODULE).apk
LOCAL_DEX_PREOPT := false

LOCAL_ENFORCE_USES_LIBRARIES := false
LOCAL_JNI_SHARED_LIBRARIES_ABI := arm64
MY_LOCAL_PREBUILT_JNI_LIBS := \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/libonnxruntime.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkai_service.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkllmrt.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librockasr.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkllmtranslate.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librockx.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/libomp.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librknnrt.so

MY_APP_LIB_PATH := $(TARGET_OUT)/app/$(LOCAL_MODULE)/lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)
LOCAL_POST_INSTALL_CMD :=     mkdir -p $(MY_APP_LIB_PATH)     $(foreach lib, $(MY_LOCAL_PREBUILT_JNI_LIBS), ; cp -f $(LOCAL_PATH)/$(lib) $(MY_APP_LIB_PATH)/$(notdir $(lib)))

include $(BUILD_PREBUILT)
