DEBUG = 0
FINALPACKAGE = 1

ARCHS = arm64 arm64e

# Share the SDK and deployment targets with the PreferenceBundle.
include AxsIconMorphBuild.mk
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = AxsIconMorph
AxsIconMorph_FILES = $(wildcard Hooks/*.xm Sources/*.m)
AxsIconMorph_CFLAGS = -fobjc-arc -I./Headers -I./Sources
AxsIconMorph_FRAMEWORKS = UIKit Foundation CoreFoundation
AxsIconMorph_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += AxsIconMorphPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk
