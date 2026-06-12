//
//  MKCUDuplicateDataFilterModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDuplicateDataFilterProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUDuplicateDataFilterModel : NSObject<MKScannerDuplicateDataFilterProtocol>

/// 是否支持Strategy
@property (nonatomic, assign)BOOL supportStrategy;

/// 0:None    1:MAC   2:MAC+Data  type  3:MAC+Raw data
@property (nonatomic, assign)NSInteger rule;

/// 0:strategy1 1:strategy2
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, copy)NSString *time;

@end

NS_ASSUME_NONNULL_END
