#import <React/RCTBridgeModule.h>

@interface AppwriteCookies : NSObject <RCTBridgeModule>
@end

@implementation AppwriteCookies

RCT_EXPORT_MODULE()

+ (BOOL)requiresMainQueueSetup
{
    return NO;
}

// Read by Tracking for first_open and app_updated, so the SDK needs no app-info dependency.
- (NSDictionary *)constantsToExport
{
    NSString *version = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    return @{@"appVersion": version ?: @"", @"updated": @([self updated])};
}

// Whether this install was updated from an earlier version of the app. An update replaces the app bundle and keeps
// the data container, so only an updated install has a container older than its bundle.
- (BOOL)updated
{
    NSFileManager *files = [NSFileManager defaultManager];
    NSDate *installed = [[files attributesOfItemAtPath:NSHomeDirectory() error:nil] fileCreationDate];
    NSDate *bundled = [[files attributesOfItemAtPath:[[NSBundle mainBundle] bundlePath] error:nil] fileCreationDate];
    return installed != nil && bundled != nil && [installed compare:bundled] == NSOrderedAscending;
}

RCT_EXPORT_METHOD(session:(NSString *)url
                  project:(NSString *)project
                  resolve:(RCTPromiseResolveBlock)resolve
                  reject:(RCTPromiseRejectBlock)reject)
{
    NSString *name = [@"a_session_" stringByAppendingString:project];
    NSURL *target = [NSURL URLWithString:url];
    if (target == nil) {
        resolve([NSNull null]);
        return;
    }
    for (NSHTTPCookie *cookie in [[NSHTTPCookieStorage sharedHTTPCookieStorage] cookiesForURL:target]) {
        if ([cookie.name isEqualToString:name]) {
            resolve(cookie.value);
            return;
        }
    }
    resolve([NSNull null]);
}

@end
