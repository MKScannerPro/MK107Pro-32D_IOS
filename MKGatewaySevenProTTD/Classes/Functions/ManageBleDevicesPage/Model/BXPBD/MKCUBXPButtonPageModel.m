//
//  MKCUBXPButtonPageModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCUBXPButtonPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

#import "MKCUButtonDFUModel.h"
#import "MKCUButtonDFUV2Model.h"

#import "MKCUBXPButtonAccDataPageModel.h"
#import "MKCUBXPButtonAdvParamsModel.h"
#import "MKCUBXPButtonRemoteReminderModel.h"

@implementation MKCUBXPButtonPageModel

- (void)dealloc {
    NSLog(@"MKCUBXPButtonPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _title = [MKScannerDeviceModelManager shared].deviceName;
        _isV2 = [MKScannerDeviceModelManager shared].isV2;
        _deviceBleInfo = [MKCUManageBleDevicesManager shared].deviceBleInfo;
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV1Protocol>)dfuProtocol1 {
    return [[MKCUButtonDFUModel alloc] init];
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol2 {
    return [[MKCUButtonDFUV2Model alloc] init];
}

- (id <MKScannerRemoteReminderProtocol>)remoteReminderProtocol {
    return [[MKCUBXPButtonRemoteReminderModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKCUBXPButtonAccDataPageModel alloc] init];
}

- (id <MKScannerBXPCAdvParamsProtocol>)advProtocol {
    return [[MKCUBXPButtonAdvParamsModel alloc] init];
}

- (void)clearTriggerEventCountWithType:(NSInteger)type
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_clearTriggerEventCount:type
                                          bleMac:[MKCUManageBleDevicesManager shared].bleMac
                                      macAddress:[MKScannerDeviceModelManager shared].macAddress
                                           topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                        sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                     failedBlock:failedBlock];
}

- (void)readConnectedStatusWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPButtonConnectedStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:sucBlock
                                                            failedBlock:failedBlock];
}

- (void)dismissBXPButtonAlarmStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_dismissBXPButtonAlarmStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:sucBlock
                                                           failedBlock:failedBlock];
}

- (void)disconnectWithSucBlock:(void (^)(id returnData))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_disconnectNormalBleDeviceWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                                   macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                        topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                     sucBlock:sucBlock
                                                  failedBlock:failedBlock];
}

- (void)powerOffWithSucBlock:(void (^)(id returnData))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_bxpBtnRemotePowerOffWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                sucBlock:sucBlock
                                             failedBlock:failedBlock];
}

#pragma mark - notes
- (void)receiveDisconnect:(NSNotification *)note {
    NSDictionary *user = note.userInfo;
    if (!ValidDict(user) || !ValidStr(user[@"device_info"][@"mac"]) || ![[MKScannerDeviceModelManager shared].macAddress isEqualToString:user[@"device_info"][@"mac"]]) {
        return;
    }
    NSDictionary *dataDic = user[@"data"];
    if (![dataDic[@"mac"] isEqualToString:self.deviceBleInfo[@"data"][@"mac"]]) {
        return;
    }
    if (self.receiveDisconnectBlock) {
        self.receiveDisconnectBlock();
    }
}

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKCUReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
