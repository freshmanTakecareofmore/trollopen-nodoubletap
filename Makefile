TARGET = iphone:clang:latest:15.0
ARCHS = arm64

INSTALL_TARGET_PROCESSES = TrollOpen

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = NoopDoubleTap
NoopDoubleTap_FILES = Tweak.x
NoopDoubleTap_FRAMEWORKS = Foundation
NoopDoubleTap_CFLAGS = -fobjc-arc -fblocks

include $(THEOS)/makefiles/tweak.mk
