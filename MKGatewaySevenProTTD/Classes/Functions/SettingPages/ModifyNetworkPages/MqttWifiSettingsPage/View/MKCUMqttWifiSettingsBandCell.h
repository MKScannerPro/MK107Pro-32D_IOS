//
//  MKCUMqttWifiSettingsBandCell.h
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/01.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MKBaseCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCUMqttWifiSettingsBandCellModel : NSObject

@property (nonatomic, assign)NSInteger country;

@end

@protocol MKCUMqttWifiSettingsBandCellDelegate <NSObject>

- (void)cu_mqttWifiSettingsBandCell_countryChanged:(NSInteger)country;

@end

@interface MKCUMqttWifiSettingsBandCell : MKBaseCell

@property (nonatomic, strong)MKCUMqttWifiSettingsBandCellModel *dataModel;

@property (nonatomic, weak)id <MKCUMqttWifiSettingsBandCellDelegate>delegate;

+ (MKCUMqttWifiSettingsBandCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
