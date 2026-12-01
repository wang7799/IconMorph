#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import "AxsIconMorphConfig.h"

static inline void axs_iconmorph_applyEffectsToIconView(SBIconView *iconView) {
    AxsIconMorphConfig *cfg = [AxsIconMorphConfig axs_iconmorph_shared];
    if (![cfg axs_iconmorph_isEnabled]) { return; }
    dispatch_async(dispatch_get_main_queue(), ^{ /* effects implementation */ });
}

%hook SBIconView
- (void)layoutSubviews { %orig; axs_iconmorph_applyEffectsToIconView(self); }
- (void)didMoveToWindow { %orig; axs_iconmorph_applyEffectsToIconView(self); }
%end
