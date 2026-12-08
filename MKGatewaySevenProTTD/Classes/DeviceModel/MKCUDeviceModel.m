//
//  MKCUDeviceModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCUDeviceModel.h"

#import "MKScannerDeviceDBConfig.h"

#import "MKMacroDefines.h"

#import "MKCUMQTTDataManager.h"

@implementation MKCUDeviceModel

- (void)dealloc{
    NSLog(@"MKCUDeviceModel销毁");
}

#pragma mark - public method

- (NSString *)currentSubscribedTopic {
    if (ValidStr([MKCUMQTTDataManager shared].serverParams.publishTopic)) {
        return [MKCUMQTTDataManager shared].serverParams.publishTopic;
    }
    return self.subscribedTopic;
}

- (NSString *)currentPublishedTopic {
    if (ValidStr([MKCUMQTTDataManager shared].serverParams.subscribeTopic)) {
        return [MKCUMQTTDataManager shared].serverParams.subscribeTopic;
    }
    return self.publishedTopic;
}

+ (MKScannerDeviceDBConfig *)dbConfig {
    static MKScannerDeviceDBConfig *config = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        config = [MKScannerDeviceDBConfig configWithDBName:@"CUDeviceDB"
                                                tableName:@"CUDeviceTable"
                                              deviceClass:[MKCUDeviceModel class]
                                             extraColumns:@[@"lwtStatus", @"lwtTopic"]];
    });
    return config;
}

@end
