#pragma once

#import <Foundation/Foundation.h>

@interface AxsIconMorphConfig : NSObject
+ (instancetype)axs_iconmorph_shared;
- (BOOL)axs_iconmorph_isEnabled;
- (BOOL)axs_iconmorph_breathingEnabled;
- (BOOL)axs_iconmorph_frostedEnabled;
- (double)axs_iconmorph_pulseIntensity;
- (double)axs_iconmorph_pulseSpeed;
- (double)axs_iconmorph_blurRadius;
- (double)axs_iconmorph_cornerRadius;
- (id)axs_iconmorph_valueForKey:(NSString *)key defaultValue:(id)defaultValue;
- (void)axs_iconmorph_reload;
@end
