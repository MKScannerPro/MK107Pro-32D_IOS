//
//  MKCUButtonPageV1Model.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/6/12.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKCUButtonPageV1Model.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

#import "MKCUButtonDFUModel.h"

@implementation MKCUButtonPageV1Model

- (void)dealloc {
    NSLog(@"MKCUButtonPageV1Model销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        [self setupParams];
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV1Protocol>)dfuProtocol1 {
    return [[MKCUButtonDFUModel alloc] init];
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

- (void)readDeviceDatasWithSucBlock:(void (^)(MKScannerBXPButtonReadModel *readModel))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPButtonConnectedStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            NSError *error = [[NSError alloc] initWithDomain:@"BXPButton"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":@"Read Failed"}];
            if (failedBlock) {
                failedBlock(error);
            }
            return;
        }
        MKScannerBXPButtonReadModel *tempModel = [[MKScannerBXPButtonReadModel alloc] init];
        tempModel.batteryVoltage = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_v"]];
        tempModel.singleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"single_alarm_num"]];
        tempModel.doubleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"double_alarm_num"]];
        tempModel.longAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"long_alarm_num"]];
        tempModel.alarmStatus = [NSString stringWithFormat:@"%@",returnData[@"data"][@"alarm_status"]];
        if (sucBlock) {
            sucBlock(tempModel);
        }
    }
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

- (void)ledReminderWithInterval:(NSInteger)interval
                       duration:(NSInteger)duration
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_bxpBtnLedRemoteReminderWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                               blinkingTime:duration
                                           blinkingInterval:interval
                                                 macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                      topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                   sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                failedBlock:failedBlock];
}

- (void)buzzerReminderWithInterval:(NSInteger)interval
                          duration:(NSInteger)duration
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_bxpBtnBuzzerRemoteReminderWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                                      ringTime:duration
                                                  ringInterval:interval
                                                    macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                         topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                      sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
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

#pragma mark - Private method
- (void)setupParams {
    _title = [MKScannerDeviceModelManager shared].deviceName;
    _deviceBleInfo = [MKCUManageBleDevicesManager shared].deviceBleInfo;
}

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKCUReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
