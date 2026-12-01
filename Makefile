ARCHS = armv7
TARGET = iphone:clang:latest:6.0
DEBUG = 0

PACKAGE_VERSION = 1.0.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MMKeyboard6
MMKeyboard6_FILES = Tweak.xm
MMKeyboard6_FRAMEWORKS = UIKit Foundation CoreGraphics QuartzCore CoreText AudioToolbox
MMKeyboard6_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -fno-exceptions

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += mmfontpatch
include $(THEOS_MAKE_PATH)/aggregate.mk
