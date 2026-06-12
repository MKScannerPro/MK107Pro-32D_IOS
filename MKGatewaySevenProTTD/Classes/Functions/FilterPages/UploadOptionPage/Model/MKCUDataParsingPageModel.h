//
//  MKCUDataParsingPageModel.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2026/6/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDataParsingPageProtocol.h"

#import "MKCUMQTTConfigDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUDataParsingPageModel : NSObject<MKScannerDataParsingPageProtocol,mk_cu_dataParsingSettingProtocol>

@property (nonatomic, assign)BOOL iBeacon;

@property (nonatomic, assign)BOOL uid;

@property (nonatomic, assign)BOOL url;

@property (nonatomic, assign)BOOL tlm;

@property (nonatomic, assign)BOOL deviceInfo;

@property (nonatomic, assign)BOOL acc;

@property (nonatomic, assign)BOOL th;

@property (nonatomic, assign)BOOL button;

@property (nonatomic, assign)BOOL sensor;

@property (nonatomic, assign)BOOL pir;

@property (nonatomic, assign)BOOL tof;

@property (nonatomic, assign)BOOL nanoBeacon;

@end

NS_ASSUME_NONNULL_END
