//
//  ATMentaNativeDelegate.h
//  ATMentaGlobalAdapter
//
//  Created by vlion on 2026/2/2.
//

#import <Foundation/Foundation.h>
#import "ATMentaAdapterCommonHeader.h"

@interface ATMentaNativeDelegate : NSObject<MentaMediationNativeExpressDelegate, MentaNativeSelfRenderDelegate>

@property (nonatomic, strong) ATNativeAdStatusBridge *adStatusBridge;
@property (nonatomic, strong) ATAdMediationArgument *adMediationArgument;

@end
