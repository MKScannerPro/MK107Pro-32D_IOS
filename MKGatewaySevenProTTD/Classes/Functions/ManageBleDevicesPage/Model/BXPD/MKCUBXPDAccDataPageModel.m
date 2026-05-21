//
//  MKCUBXPDAccDataPageModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKCUBXPDAccDataPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKCUMQTTDataManager.h"
#import "MKCUMQTTInterface.h"

#import "MKCUManageBleDevicesManager.h"

@implementation MKCUBXPDAccDataPageModel

- (void)dealloc {
    NSLog(@"MKCUBXPDAccDataPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _mailFileName = @"BXP-D AccData.txt";
    }
    return self;
}

#pragma mark - Notes
- (void)receiveAccDatas:(NSNotification *)note {
    NSDictionary *user = note.userInfo;
    if (!ValidDict(user) || !ValidStr(user[@"device_info"][@"mac"]) || ![[MKScannerDeviceModelManager shared].macAddress isEqualToString:user[@"device_info"][@"mac"]]) {
        return;
    }
    NSDictionary *dataDic = user[@"data"];
    if (![dataDic[@"mac"] isEqualToString:[MKCUManageBleDevicesManager shared].bleMac]) {
        return;
    }
    NSString *xAxisData = [NSString stringWithFormat:@"%@",dataDic[@"x_axis_data"]];
    NSString *yAxisData = [NSString stringWithFormat:@"%@",dataDic[@"y_axis_data"]];
    NSString *zAxisData = [NSString stringWithFormat:@"%@",dataDic[@"z_axis_data"]];
    if (self.receiveAccDataBlock) {
        self.receiveAccDataBlock(xAxisData, yAxisData, zAxisData);
    }
}


#pragma mark - Public method

/// 监听Acc数据
- (void)notifyAccData:(BOOL)isOn
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError *error))failedBlock {
    [MKCUMQTTInterface cu_bxpBXPDNotifyAccDataWithBleMac:[MKCUManageBleDevicesManager shared].bleMac
                                                  notify:isOn
                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                sucBlock:^(id  _Nonnull returnData) {
        if (isOn) {
            [[NSNotificationCenter defaultCenter] addObserver:self
                                                     selector:@selector(receiveAccDatas:)
                                                         name:MKCUReceiveBXPDAccDataNotification
                                                       object:nil];
        }else {
            [[NSNotificationCenter defaultCenter] removeObserver:self];
        }
        if (sucBlock) {
            sucBlock();
        }
    }
                                             failedBlock:failedBlock];
}

@end
