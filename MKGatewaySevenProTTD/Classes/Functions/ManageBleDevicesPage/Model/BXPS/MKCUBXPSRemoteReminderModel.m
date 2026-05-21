//
//  MKCUBXPSRemoteReminderModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2025/1/20.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKCUBXPSRemoteReminderModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

@implementation MKCUBXPSRemoteReminderModel

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_bxpBXPSLedRemoteReminderWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                                       color:self.color
                                                blinkingTime:[self.blinkingTime integerValue]
                                            blinkingInterval:[self.blinkingInterval integerValue]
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
