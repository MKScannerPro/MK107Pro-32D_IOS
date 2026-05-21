//
//  MKCUBXPButtonCRPageModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCUBXPButtonCRPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

#import "MKCUButtonDFUV2Model.h"

#import "MKCUBXPButtonCRAccDataPageModel.h"
#import "MKCUBXPButtonCRAdvParamsModel.h"
#import "MKCUBXPButtonCRAlarmEventModel.h"
#import "MKCUBXPButtonCRRemoteReminderModel.h"


@implementation MKCUBXPButtonCRPageModel

- (void)dealloc {
    NSLog(@"MKCUBXPButtonCRPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _title = [MKScannerDeviceModelManager shared].deviceName;
        _deviceBleInfo = [MKCUManageBleDevicesManager shared].deviceBleInfo;
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol {
    return [[MKCUButtonDFUV2Model alloc] init];
}

- (id <MKScannerRemoteReminderProtocol>)remoteReminderProtocol {
    return [[MKCUBXPButtonCRRemoteReminderModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKCUBXPButtonCRAccDataPageModel alloc] init];
}

- (id <MKScannerBXPButtonCRAlarmEventProtocol>)alarmEventProtocol {
    return [[MKCUBXPButtonCRAlarmEventModel alloc] init];
}

- (id <MKScannerBXPCAdvParamsProtocol>)advProtocol {
    return [[MKCUBXPButtonCRAdvParamsModel alloc] init];
}

- (void)clearEventCountWithType:(NSInteger)type
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_clearBXPButtonCREventCountWithType:type
                                               bleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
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
    [MKCUMQTTInterface cu_readBXPButtonCRConnectedStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
                                                               macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                 sucBlock:sucBlock
                                                              failedBlock:failedBlock];
}

- (void)dismissBXPButtonCRAlarmStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_dismissBXPButtonCRAlarmStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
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
    [MKCUMQTTInterface cu_bxpBtnCRRemotePowerOffWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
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
