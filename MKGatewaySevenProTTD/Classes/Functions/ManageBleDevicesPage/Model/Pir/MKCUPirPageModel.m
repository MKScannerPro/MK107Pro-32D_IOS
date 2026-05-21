//
//  MKCUPirPageModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCUPirPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

#import "MKCUButtonDFUV2Model.h"

#import "MKCUPirAdvParamsModel.h"
#import "MKCUPirSensorDataPageModel.h"
#import "MKCUPirSensorParamsPageModel.h"


@implementation MKCUPirPageModel

- (void)dealloc {
    NSLog(@"MKCUPirPageModel销毁");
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

- (id <MKScannerPirAdvParamsProtocol>)advProtocol {
    return [[MKCUPirAdvParamsModel alloc] init];
}

- (id <MKScannerPirSensorDataProtocol>)sensorDataProtocol {
    return [[MKCUPirSensorDataPageModel alloc] init];
}

- (id <MKScannerPirSensorParamsProtocol>)sensorParamsProtocol {
    return [[MKCUPirSensorParamsPageModel alloc] init];
}

- (void)readConnectedStatusWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readMKPirConnectedStatusWithBleMacAddress:[MKCUManageBleDevicesManager shared].bleMac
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
    [MKCUMQTTInterface cu_bxpMKPirPowerOffWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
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
