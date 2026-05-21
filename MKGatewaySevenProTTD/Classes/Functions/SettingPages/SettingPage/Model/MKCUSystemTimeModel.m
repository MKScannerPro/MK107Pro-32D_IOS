//
//  MKCUSystemTimeModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/5/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCUSystemTimeModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTInterface.h"

#import "MKCUNTPServerModel.h"

@implementation MKCUSystemTimeModel

- (id <MKScannerNTPServerProtocol>)ntpServerProtocol {
    return [[MKCUNTPServerModel alloc] init];
}

- (void)readUTCTimeDataWithSucBlock:(void (^)(NSDictionary *dic))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readDeviceUTCTimeWithMacAddress:[MKScannerDeviceModelManager shared].macAddress
                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                 sucBlock:sucBlock
                                              failedBlock:failedBlock];
}

- (void)configTimezone:(NSInteger)timeZone
             timestamp:(NSTimeInterval)timestamp
              sucBlock:(void (^)(void))sucBlock
           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_configDeviceTimeZone:timeZone
                                     timestamp:timestamp
                                    macAddress:[MKScannerDeviceModelManager shared].macAddress
                                         topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                      sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                   failedBlock:failedBlock];
}

@end
