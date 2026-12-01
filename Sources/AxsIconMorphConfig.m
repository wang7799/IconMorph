#import "AxsIconMorphConfig.h"
#import "AxsIconMorphPreferences.h"

@interface AxsIconMorphConfig ()
@property (atomic, copy) NSDictionary *snapshot;
@property (nonatomic, strong) dispatch_queue_t reloadQueue;
@end

static void axs_iconmorph_preferencesDidChange(CFNotificationCenterRef center, void *observer, CFStringRef name, const void *object, CFDictionaryRef info) {
    AxsIconMorphConfig *config = (__bridge AxsIconMorphConfig *)observer;
    dispatch_async(config.reloadQueue, ^{ [config axs_iconmorph_reload]; });
}

@implementation AxsIconMorphConfig
+ (instancetype)axs_iconmorph_shared { static AxsIconMorphConfig *instance; static dispatch_once_t onceToken; dispatch_once(&onceToken, ^{ instance = [[self alloc] init]; }); return instance; }
- (instancetype)init { self = [super init]; if (self) { _reloadQueue = dispatch_queue_create("com.axs.iconmorph.preferences", DISPATCH_QUEUE_SERIAL); [self axs_iconmorph_reload]; CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), (__bridge const void *)self, axs_iconmorph_preferencesDidChange, (__bridge CFStringRef)AxsIconMorphPreferencesChanged, NULL, CFNotificationSuspensionBehaviorDeliverImmediately); dispatch_async(_reloadQueue, ^{ [self axs_iconmorph_reload]; }); } return self; }
- (void)axs_iconmorph_reload { self.snapshot = axs_iconmorph_readPreferences(); dispatch_async(dispatch_get_main_queue(), ^{ [[NSNotificationCenter defaultCenter] postNotificationName:AxsIconMorphPreferencesChanged object:self]; }); }
- (id)axs_iconmorph_valueForKey:(NSString *)key defaultValue:(id)defaultValue { return self.snapshot[key] ?: defaultValue; }
- (BOOL)axs_iconmorph_isEnabled { id value = [self axs_iconmorph_valueForKey:@"enabled" defaultValue:@(NO)]; return [value isKindOfClass:[NSNumber class]] ? [value boolValue] : NO; }
- (BOOL)axs_iconmorph_breathingEnabled { id value = [self axs_iconmorph_valueForKey:@"breathingEnabled" defaultValue:@(NO)]; return [value isKindOfClass:[NSNumber class]] ? [value boolValue] : NO; }
- (BOOL)axs_iconmorph_frostedEnabled { id value = [self axs_iconmorph_valueForKey:@"frostedEnabled" defaultValue:@(NO)]; return [value isKindOfClass:[NSNumber class]] ? [value boolValue] : NO; }
- (double)axs_iconmorph_pulseIntensity { id value = [self axs_iconmorph_valueForKey:@"pulseIntensity" defaultValue:@(0.5)]; return [value isKindOfClass:[NSNumber class]] ? [value doubleValue] : 0.5; }
- (double)axs_iconmorph_pulseSpeed { id value = [self axs_iconmorph_valueForKey:@"pulseSpeed" defaultValue:@(1.0)]; return [value isKindOfClass:[NSNumber class]] ? [value doubleValue] : 1.0; }
- (double)axs_iconmorph_blurRadius { id value = [self axs_iconmorph_valueForKey:@"blurRadius" defaultValue:@(10.0)]; return [value isKindOfClass:[NSNumber class]] ? [value doubleValue] : 10.0; }
- (double)axs_iconmorph_cornerRadius { id value = [self axs_iconmorph_valueForKey:@"cornerRadius" defaultValue:@(12.0)]; return [value isKindOfClass:[NSNumber class]] ? [value doubleValue] : 12.0; }
- (void)dealloc { CFNotificationCenterRemoveEveryObserver(CFNotificationCenterGetDarwinNotifyCenter(), (__bridge const void *)self); }
@end
