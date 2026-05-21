//
//  MKCUReconnectTimeModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerReconnectTimeProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUReconnectTimeModel : NSObject<MKScannerReconnectTimeProtocol>

@property (nonatomic, copy)NSString *timeout;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
