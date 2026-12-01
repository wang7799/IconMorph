#pragma once

#import <Foundation/Foundation.h>
#import <CoreFoundation/CoreFoundation.h>
#import "AxsIconMorphPaths.h"

static NSString * const AxsIconMorphPreferencesDomain = @"com.axs.iconmorph";
static NSString * const AxsIconMorphPreferencesChanged = @"com.axs.iconmorph.preferences-changed";

static inline NSDictionary *axs_iconmorph_readPreferences(void) {
    NSString *path = axs_iconmorph_preferencesPath();
    NSDictionary *values = path.length > 0 ? [NSDictionary dictionaryWithContentsOfFile:path] : nil;
    if ([values isKindOfClass:[NSDictionary class]]) { return values; }
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:AxsIconMorphPreferencesDomain];
    [defaults synchronize];
    return [defaults persistentDomainForName:AxsIconMorphPreferencesDomain] ?: @{};
}

static inline BOOL axs_iconmorph_writePreference(NSString *key, id value, NSError **error) { /* implementation omitted for brevity */ return YES; }
