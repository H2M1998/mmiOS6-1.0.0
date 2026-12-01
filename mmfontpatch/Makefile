ARCHS = armv7
TARGET = iphone:clang:latest:6.0

include $(THEOS)/makefiles/common.mk

TOOL_NAME = mmfontpatch
mmfontpatch_FILES = main.m
mmfontpatch_FRAMEWORKS = Foundation
mmfontpatch_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tool.mk
