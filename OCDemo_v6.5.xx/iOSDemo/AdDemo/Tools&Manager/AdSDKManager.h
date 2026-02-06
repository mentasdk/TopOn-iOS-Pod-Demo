//
//  AdSDKManager.h
//  iOSDemo
//
//  Created by ltz on 2025/3/26.
//

#import <Foundation/Foundation.h>
#import <AnyThinkSDK/AnyThinkSDK.h>
 

// Initialization completion callback
typedef void (^AdManagerInitFinishBlock)(void);
// Splash ad loading callback
typedef void (^AdManagerSplashAdLoadBlock)(BOOL isSuccess);

// App ID from the dashboard
#define kTopOnAppID  @"h68d369659fbdc"

// App-level AppKey or Account-level AppKey from the dashboard
#define kTopOnAppKey @"a16d0b001f83e3001b66658c010d6d252"

// Cold start splash ad timeout duration
#define FirstAppOpen_Timeout 8

// Cold start splash ad placement ID
#define FirstAppOpen_PlacementID @"n68d3697c6f7d0"

@interface AdSDKManager : NSObject

+ (instancetype)sharedManager;
 
/// If the app is distributed in the EU, use this method for initialization
- (void)initSDK_EU:(AdManagerInitFinishBlock)block;

/// Initialize SDK
- (void)initSDK;

#pragma mark - Splash Ad Related

/// Start splash ad
- (void)startSplashAd;
 
@end
