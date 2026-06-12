//
//  MKCUSettingForV2PageModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/6/12.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCUSettingForV2PageModel : NSObject

@property (nonatomic, assign)BOOL output;

@property (nonatomic, assign)BOOL outputByButton;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
