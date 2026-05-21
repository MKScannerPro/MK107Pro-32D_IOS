//
//  MKCUResetByButtonModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/5/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCUResetByButtonModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTInterface.h"

@implementation MKCUResetByButtonModel

- (instancetype)init {
    if (self = [super init]) {
        _supportDisable = NO;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readKeyResetTypeWithMacAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        self.type = [returnData[@"data"][@"key_reset_type"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_configKeyResetType:self.type macAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end
