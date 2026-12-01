include ../AxsIconMorphBuild.mk
include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = AxsIconMorphPrefs
AxsIconMorphPrefs_FILES = $(wildcard *.m)
AxsIconMorphPrefs_CFLAGS = -fobjc-arc -I../Sources
AxsIconMorphPrefs_FRAMEWORKS = UIKit Foundation CoreFoundation
AxsIconMorphPrefs_PRIVATE_FRAMEWORKS = Preferences
AxsIconMorphPrefs_INSTALL_PATH = /Library/PreferenceBundles

include $(THEOS_MAKE_PATH)/bundle.mk
