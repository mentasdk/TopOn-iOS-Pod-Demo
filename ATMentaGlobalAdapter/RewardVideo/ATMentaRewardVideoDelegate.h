//
//  ATMentaRewardVideoDelegate.h
//  ATMentaGlobalAdapter
//
//  Created by vlion on 2026/2/2.
//

#import <Foundation/Foundation.h>
#import "ATMentaAdapterCommonHeader.h"

@interface ATMentaRewardVideoDelegate : NSObject<MentaMediationRewardVideoDelegate>

@property (nonatomic, strong) ATRewardedAdStatusBridge * adStatusBridge;

@end
