TARGET := iphone:clang:16.0:14.0
INSTALL_TARGET_PROCESSES = MissionControl
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = MissionControl
MissionControl_FILES = main.m MissionControlAppDelegate.m MissionControlViewController.m
MissionControl_FRAMEWORKS = UIKit Foundation WebKit
MissionControl_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_INSTANCE)/application.mk