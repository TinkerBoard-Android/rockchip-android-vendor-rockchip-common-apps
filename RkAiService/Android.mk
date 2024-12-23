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
LOCAL_PREBUILT_JNI_LIBS := \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/libonnxruntime.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkai_service.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkllmrt.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librockasr.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librkllmtranslate.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librockx.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/libomp.so \
        lib/$(LOCAL_JNI_SHARED_LIBRARIES_ABI)/librknnrt.so

include $(BUILD_PREBUILT)
