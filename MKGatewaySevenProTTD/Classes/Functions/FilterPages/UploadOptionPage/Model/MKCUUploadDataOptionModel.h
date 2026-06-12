//
//  MKCUUploadDataOptionModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerUploadDataOptionV2Protocol.h"

#import "MKCUMQTTConfigDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUUploadDataOptionModel : NSObject<MKScannerUploadDataOptionV2Protocol,cu_uploadDataOptionProtocol>

/// V2版本固件
@property (nonatomic, assign)BOOL isV2;

@property (nonatomic, assign)BOOL timestamp;

/// V1
@property (nonatomic, assign)BOOL rawData_advertising;

/// V1
@property (nonatomic, assign)BOOL rawData_response;

/// V2
@property (nonatomic, assign)BOOL adv_data;

@end

NS_ASSUME_NONNULL_END
