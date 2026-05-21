//
//  MKCUConnectSuccessController.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKScannerCommonModule/MKScannerBaseController.h>

NS_ASSUME_NONNULL_BEGIN

@class MKCUDeviceModel;
@interface MKCUConnectSuccessController : MKScannerBaseController

@property (nonatomic, strong)MKCUDeviceModel *deviceModel;

@end

NS_ASSUME_NONNULL_END
