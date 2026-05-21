//
//  MKCUNearbyWifiModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/5/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBleNearbyWifiProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUNearbyWifiModel : NSObject<MKScannerBleNearbyWifiProtocol>

@property (nonatomic, copy)void (^receiveWifiBlock)(NSString *content);

- (void)startWifiScanWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
