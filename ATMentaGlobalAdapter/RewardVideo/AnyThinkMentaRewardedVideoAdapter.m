//
//  AnyThinkMentaRewardedVideoAdapter.h
//  ATMentaGlobalAdapter
//
//  Created by vlion on 2026/2/2.
//

#import "AnyThinkMentaRewardedVideoAdapter.h"
#import "ATMentaRewardVideoDelegate.h"

@interface AnyThinkMentaRewardedVideoAdapter()

@property (nonatomic, strong) MentaMediationRewardVideo *rewardAd;
@property (nonatomic, strong) ATMentaRewardVideoDelegate *rewardedVideoDelegate;

@end


@implementation AnyThinkMentaRewardedVideoAdapter
 
#pragma mark - Ad load
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    ATMentaParam *param = [[ATMentaParam alloc] initWithDictionary:argument.serverContentDic];
    if (param.slotError) {
        NSLog(@"%@ 广告位Id为空", NSStringFromClass(self.class));
        return;
    }
    
    self.rewardAd = [[MentaMediationRewardVideo alloc] initWithPlacementID:param.slotId];
    self.rewardAd.delegate = self.rewardedVideoDelegate;
    [self.rewardAd loadAd];
}
 
#pragma mark - Ad show
- (void)showRewardedVideoInViewController:(UIViewController *)viewController {
    [self.rewardAd showAdFromRootViewController:viewController];
}

#pragma mark - Ad ready
- (BOOL)adReadyRewardedWithInfo:(NSDictionary *)info {
    return self.rewardAd.isAdReady;
}

#pragma mark - C2S Win Loss
- (void)didReceiveBidResult:(ATBidWinLossResult *)result {
    if (result.bidResultType == ATBidWinLossResultTypeWin) {
        [self sendWin:result];
        return;
    }
    [self sendLoss:result];
}

- (void)sendWin:(ATBidWinLossResult *)result {
    NSMutableDictionary *infoDict = [ATMentaBaseAdapter getWinInfoResult:result];
    [self.rewardAd sendWinnerNotificationWith:infoDict];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
    NSMutableDictionary *infoDict = [ATMentaBaseAdapter getLossInfoResult:result];
    [self.rewardAd sendLossNotificationWithWinnerPrice:result.winPrice info:infoDict];
}

#pragma mark - lazy
- (ATMentaRewardVideoDelegate *)rewardedVideoDelegate{
    if (_rewardedVideoDelegate == nil) {
        _rewardedVideoDelegate = [[ATMentaRewardVideoDelegate alloc] init];
        _rewardedVideoDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _rewardedVideoDelegate;
}

@end
