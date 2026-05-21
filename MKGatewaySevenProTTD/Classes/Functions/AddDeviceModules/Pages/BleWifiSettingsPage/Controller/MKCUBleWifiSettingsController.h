//
//  MKCUBleWifiSettingsController.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKScannerCommonModule/MKScannerBleBaseController.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCUBleWifiSettingsController : MKScannerBleBaseController

/// 是否是V2版本
@property (nonatomic, assign)BOOL isV2;

@end

NS_ASSUME_NONNULL_END
