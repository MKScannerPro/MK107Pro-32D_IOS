//
//  MKCUBleDevicesPageAdopter.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCUBleDevicesPageAdopter.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

#import "MKScannerBXPButtonCRController.h"
#import "MKScannerButtonV1Controller.h"
#import "MKScannerBXPButtonController.h"
#import "MKScannerBXPCController.h"
#import "MKScannerBXPDController.h"
#import "MKScannerBXPSController.h"
#import "MKScannerBXPTController.h"
#import "MKScannerPirController.h"
#import "MKScannerTofController.h"
#import "MKScannerNormalConnectedController.h"

#import "MKCUBXPButtonCRPageModel.h"
#import "MKCUButtonPageV1Model.h"
#import "MKCUBXPButtonPageModel.h"
#import "MKCUBXPCPageModel.h"
#import "MKCUBXPDPageModel.h"
#import "MKCUBXPSPageModel.h"
#import "MKCUBXPTPageModel.h"
#import "MKCUPirPageModel.h"
#import "MKCUTofPageModel.h"
#import "MKCUNormalConnectedPageModel.h"

@implementation MKCUBleDevicesPageAdopter

+ (UIViewController *)loadBXPBCRPage {
    MKCUBXPButtonCRPageModel *model = [[MKCUBXPButtonCRPageModel alloc] init];
    MKScannerBXPButtonCRController *vc = [[MKScannerBXPButtonCRController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPBDPage {
    if ([MKScannerDeviceModelManager shared].isV2) {
        MKCUBXPButtonPageModel *model = [[MKCUBXPButtonPageModel alloc] init];
        MKScannerBXPButtonController *vc = [[MKScannerBXPButtonController alloc] initWithProtocol:model];
        return vc;
    }
    MKCUButtonPageV1Model *model = [[MKCUButtonPageV1Model alloc] init];
    MKScannerButtonV1Controller *vc = [[MKScannerButtonV1Controller alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPCPage {
    MKCUBXPCPageModel *model = [[MKCUBXPCPageModel alloc] init];
    MKScannerBXPCController *vc = [[MKScannerBXPCController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPDPage {
    MKCUBXPDPageModel *model = [[MKCUBXPDPageModel alloc] init];
    MKScannerBXPDController *vc = [[MKScannerBXPDController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPSPage {
    MKCUBXPSPageModel *model = [[MKCUBXPSPageModel alloc] init];
    MKScannerBXPSController *vc = [[MKScannerBXPSController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadBXPTPage {
    MKCUBXPTPageModel *model = [[MKCUBXPTPageModel alloc] init];
    MKScannerBXPTController *vc = [[MKScannerBXPTController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadMKPirPage {
    MKCUPirPageModel *model = [[MKCUPirPageModel alloc] init];
    MKScannerPirController *vc = [[MKScannerPirController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadMKTofPage {
    MKCUTofPageModel *model = [[MKCUTofPageModel alloc] init];
    MKScannerTofController *vc = [[MKScannerTofController alloc] initWithProtocol:model];
    return vc;
}

+ (UIViewController *)loadNormalConnectedPage {
    MKCUNormalConnectedPageModel *model = [[MKCUNormalConnectedPageModel alloc] init];
    MKScannerNormalConnectedController *vc = [[MKScannerNormalConnectedController alloc] initWithProtocol:model];
    return vc;
}

+ (void)connectPeripheral:(NSString *)bleMac
                     type:(MKCUManageBleDevicesType)type
                 password:(NSString *)password
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    if (type == MKCUManageBleDevicesTypeBXPBD) {
        //BXP-B-D
        [self connectBXPButtonWithPassword:password
                                    bleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPBCR) {
        //BXP-B-CR
        [self connectBXPButtonCRWithPassword:password
                                      bleMac:bleMac
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPC) {
        //BXP-C
        [self connectBXPCWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPD) {
        //BXP-D
        [self connectBXPDWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPT) {
        //BXP-T
        [self connectBXPTWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPS) {
        //BXP-S
        [self connectBXPSWithPassword:password
                               bleMac:bleMac
                             sucBlock:sucBlock
                          failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypePIR) {
        //MK Pir
        [self connectMKPirWithPassword:password
                                bleMac:bleMac
                              sucBlock:sucBlock
                           failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeTOF) {
        //MK Tof
        [self connectMKTofWithPassword:password
                                bleMac:bleMac
                              sucBlock:sucBlock
                           failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeOther) {
        //Normal Connected
        [self connectNormalDeviceWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (failedBlock) {
        failedBlock([self getErrorWithMsg:@"Type error"]);
    }
}

+ (void)readConnectedDeviceInfoWithBleMac:(NSString *)bleMac
                                     type:(MKCUManageBleDevicesType)type
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    if (type == MKCUManageBleDevicesTypeBXPBD) {
        //BXP-B-D
        [self readBXPButtonDeviceInfoWithBleMac:bleMac
                                       sucBlock:sucBlock
                                    failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPBCR) {
        //BXP-B-CR
        [self readBXPButtonCRDeviceInfoWithBleMac:bleMac
                                         sucBlock:sucBlock
                                      failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPC) {
        //BXP-C
        [self readBXPCDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPD) {
        //BXP-D
        [self readBXPDDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPT) {
        //BXP-T
        [self readBXPTDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeBXPS) {
        //BXP-S
        [self readBXPSDeviceInfoWithBleMac:bleMac
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypePIR) {
        //MK Pir
        [self readMKPIRDeviceInfoWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeTOF) {
        //MK Tof
        [self readMKTOFDeviceInfoWithBleMac:bleMac
                                   sucBlock:sucBlock
                                failedBlock:failedBlock];
        return;
    }
    if (type == MKCUManageBleDevicesTypeOther) {
        //Normal Connected
        [self readNormalDeviceInfoWithBleMac:bleMac
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
        return;
    }
    if (failedBlock) {
        failedBlock([self getErrorWithMsg:@"Type error"]);
    }
}

#pragma mark - 连接设备
+ (void)connectBXPButtonWithPassword:(NSString *)password
                              bleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPButtonWithPassword:password
                                                bleMac:bleMac
                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                              sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                           failedBlock:failedBlock];
}

+ (void)connectBXPButtonCRWithPassword:(NSString *)password
                                bleMac:(NSString *)bleMac
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPButtonCRWithPassword:password
                                                  bleMac:bleMac
                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                             failedBlock:failedBlock];
}

+ (void)connectBXPCWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPCWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPDWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPDWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPTWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPTWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectBXPSWithPassword:(NSString *)password
                         bleMac:(NSString *)bleMac
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectBXPSWithPassword:password
                                           bleMac:bleMac
                                       macAddress:[MKScannerDeviceModelManager shared].macAddress
                                            topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                         sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                      failedBlock:failedBlock];
}

+ (void)connectMKPirWithPassword:(NSString *)password
                          bleMac:(NSString *)bleMac
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectMKPirWithPassword:password
                                            bleMac:bleMac
                                        macAddress:[MKScannerDeviceModelManager shared].macAddress
                                             topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                          sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                       failedBlock:failedBlock];
}

+ (void)connectMKTofWithPassword:(NSString *)password
                          bleMac:(NSString *)bleMac
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectMKTofWithPassword:password
                                            bleMac:bleMac
                                        macAddress:[MKScannerDeviceModelManager shared].macAddress
                                             topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                          sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                       failedBlock:failedBlock];
}

+ (void)connectNormalDeviceWithBleMac:(NSString *)bleMac
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_connectNormalBleDeviceWithBleMac:bleMac
                                                macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                     topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                  sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            //连接失败
            if (failedBlock) {
                failedBlock([self getErrorWithMsg:returnData[@"data"][@"result_msg"]]);
            }
            return;
        }
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        
        if (sucBlock) {
            sucBlock();
        }
    }
                                               failedBlock:failedBlock];
}

#pragma mark - 读取设备信息
+ (void)readBXPButtonDeviceInfoWithBleMac:(NSString *)bleMac
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPButtonConnectedDeviceInfoWithBleMacAddress:bleMac
                                                                 macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                      topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                   sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                                failedBlock:failedBlock];
}

+ (void)readBXPButtonCRDeviceInfoWithBleMac:(NSString *)bleMac
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPButtonCRConnectedDeviceInfoWithBleMacAddress:bleMac
                                                                   macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                        topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                     sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                                  failedBlock:failedBlock];
}

+ (void)readBXPCDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPCConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPDDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPDConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPTDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPTConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readBXPSDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readBXPSConnectedDeviceInfoWithBleMacAddress:bleMac
                                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                              sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                           failedBlock:failedBlock];
}

+ (void)readMKPIRDeviceInfoWithBleMac:(NSString *)bleMac
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readMKPirConnectedDeviceInfoWithBleMacAddress:bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                            failedBlock:failedBlock];
}

+ (void)readMKTOFDeviceInfoWithBleMac:(NSString *)bleMac
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readMKTofConnectedDeviceInfoWithBleMacAddress:bleMac
                                                             macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                  topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                               sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                            failedBlock:failedBlock];
}

+ (void)readNormalDeviceInfoWithBleMac:(NSString *)bleMac
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_readNormalConnectedDeviceInfoWithBleMacAddress:bleMac
                                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                sucBlock:^(id  _Nonnull returnData) {
        [MKCUManageBleDevicesManager shared].deviceBleInfo = returnData;
        if (sucBlock) {
            sucBlock();
        }
    }
                                                             failedBlock:failedBlock];
}

+ (NSError *)getErrorWithMsg:(NSString *)msg {
    NSError *error = [[NSError alloc] initWithDomain:@"com.moko.ManageBleDevicesManager"
                                                code:-99
                                            userInfo:@{@"errorInfo":msg}];
    return error;
}

@end
