//
//  ATMentaInterstitialDelegate.h
//  ATMentaGlobalAdapter
//
//  Created by vlion on 2026/2/2.
//

#import <Foundation/Foundation.h>
#import "ATMentaAdapterCommonHeader.h"

@interface ATMentaInterstitialDelegate : NSObject<MentaMediationInterstitialDelegate>

@property (nonatomic, strong, nonnull) ATInterstitialAdStatusBridge *adStatusBridge;

@end
