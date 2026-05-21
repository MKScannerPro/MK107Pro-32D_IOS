//
//  MKCUNearbyWifiModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/5/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCUNearbyWifiModel.h"

#import "MKCUCentralManager.h"
#import "MKCUInterface+MKCUConfig.h"

@interface MKCUNearbyWifiModel ()<mk_cu_centralManagerScanWifiDelegate>

@end

@implementation MKCUNearbyWifiModel

#pragma mark - mk_cu_centralManagerScanWifiDelegate
- (void)mk_cu_receiveWifi:(NSString *)content {
    if (self.receiveWifiBlock) {
        self.receiveWifiBlock(content);
    }
}

- (void)startWifiScanWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUInterface cu_startWifiScanWithSucBlock:^{
        [MKCUCentralManager shared].wifiDelegate = self;
    } failedBlock:failedBlock];
}

@end
