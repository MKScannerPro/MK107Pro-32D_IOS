//
//  MKCUServerForAppModel.m
//  MKGatewaySevenProTTD_Example
//
//  Created by aa on 2024/11/4.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCUServerForAppModel.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

#import "NSObject+MKModel.h"

#import "MKCUMQTTDataManager.h"

@implementation MKCUServerForAppModel

- (instancetype)init {
    if (self = [super init]) {
        [self loadServerParams];
    }
    return self;
}

- (void)clearAllParams {
    _host = @"";
    _port = @"";
    _clientID = @"";
    _subscribeTopic = @"";
    _publishTopic = @"";
    _cleanSession = YES;
    _qos = 0;
    _keepAlive = @"";
    _userName = @"";
    _password = @"";
    _sslIsOn = NO;
    _certificate = 0;
    _caFileName = @"";
    _clientFileName = @"";
}

- (NSString *)checkParams {
    if (!ValidStr(self.host) || self.host.length > 64 || ![self.host isAsciiString]) {
        return @"Host error";
    }
    if (!ValidStr(self.port) || [self.port integerValue] < 1 || [self.port integerValue] > 65535) {
        return @"Port error";
    }
    if (!ValidStr(self.clientID) || self.clientID.length > 64 || ![self.clientID isAsciiString]) {
        return @"ClientID error";
    }
    if (self.publishTopic.length > 128 || (ValidStr(self.publishTopic) && ![self.publishTopic isAsciiString])) {
        return @"PublishTopic error";
    }
    if (self.subscribeTopic.length > 128 || (ValidStr(self.subscribeTopic) && ![self.subscribeTopic isAsciiString])) {
        return @"SubscribeTopic error";
    }
    if (self.qos < 0 || self.qos > 2) {
        return @"Qos error";
    }
    if (!ValidStr(self.keepAlive) || [self.keepAlive integerValue] < 10 || [self.keepAlive integerValue] > 120) {
        return @"KeepAlive error";
    }
    if (self.userName.length > 256 || (ValidStr(self.userName) && ![self.userName isAsciiString])) {
        return @"UserName error";
    }
    if (self.password.length > 256 || (ValidStr(self.password) && ![self.password isAsciiString])) {
        return @"Password error";
    }
    if (self.sslIsOn) {
        if (self.certificate < 0 || self.certificate > 2) {
            return @"Certificate error";
        }
        if (self.certificate == 0) {
            return @"";
        }
        if (!ValidStr(self.caFileName)) {
            return @"CA File cannot be empty.";
        }
        if (self.certificate == 2 && !ValidStr(self.clientFileName)) {
            return @"Client File cannot be empty.";
        }
    }
    return @"";
}

- (void)updateValue:(NSDictionary *)json {
    MKCUServerForAppModel *model = [MKCUServerForAppModel mk_modelWithJSON:json];
    if (!model || ![model isKindOfClass:MKCUServerForAppModel.class]) {
        return;
    }
    self.host = model.host;
    self.port = model.port;
    self.clientID = model.clientID;
    self.subscribeTopic = model.subscribeTopic;
    self.publishTopic = model.publishTopic;
    self.cleanSession = model.cleanSession;
    
    self.qos = model.qos;
    self.keepAlive = model.keepAlive;
    self.userName = model.userName;
    self.password = model.password;
    self.sslIsOn = model.sslIsOn;
    self.certificate = model.certificate;
}

#pragma mark - MKScannerServerForAppProtocol
- (void)saveServerParamsAndConnect {
    [[MKCUMQTTDataManager shared] saveServerParams:self];
    [[MKCUMQTTDataManager shared] connect];
}

- (void)disconnectServer {
    [[MKCUMQTTDataManager shared] disconnect];
}

- (MKScannerMQTTSessionManagerState)sessionState {
    return (MKScannerMQTTSessionManagerState)[MKCUMQTTDataManager shared].state;
}

- (NSString *)sessionStateChangedNotificationName {
    return MKCUMQTTSessionManagerStateChangedNotification;
}

- (NSString *)needReloadTopicsNotificationName {
    return @"mk_cu_needReloadTopicsNotification";
}

- (NSString *)connectFailedNotificationName {
    return @"MKCUMQTTServerConnectFailedNotification";
}

#pragma mark - private method
- (void)loadServerParams {
    if (!ValidStr([MKCUMQTTDataManager shared].serverParams.host)) {
        //本地没有服务器参数
        self.host = @"47.104.81.55";
        self.port = @"1883";
        NSString *tempID = [NSString stringWithFormat:@"%ld",(long)(unsigned long)(1000000 + (arc4random() % 90000000))];
        self.clientID = [@"MK_" stringByAppendingString:tempID];
        self.cleanSession = YES;
        self.keepAlive = @"60";
        self.qos = 0;
        return;
    }
    self.host = [MKCUMQTTDataManager shared].serverParams.host;
    self.port = [MKCUMQTTDataManager shared].serverParams.port;
    self.clientID = [MKCUMQTTDataManager shared].serverParams.clientID;
    self.subscribeTopic = [MKCUMQTTDataManager shared].serverParams.subscribeTopic;
    self.publishTopic = [MKCUMQTTDataManager shared].serverParams.publishTopic;
    self.cleanSession = [MKCUMQTTDataManager shared].serverParams.cleanSession;
    
    self.qos = [MKCUMQTTDataManager shared].serverParams.qos;
    self.keepAlive = [MKCUMQTTDataManager shared].serverParams.keepAlive;
    self.userName = [MKCUMQTTDataManager shared].serverParams.userName;
    self.password = [MKCUMQTTDataManager shared].serverParams.password;
    self.sslIsOn = [MKCUMQTTDataManager shared].serverParams.sslIsOn;
    self.certificate = [MKCUMQTTDataManager shared].serverParams.certificate;
    self.caFileName = [MKCUMQTTDataManager shared].serverParams.caFileName;
    self.clientFileName = [MKCUMQTTDataManager shared].serverParams.clientFileName;
}

- (NSString *)fetchClientID {
    NSString *valueString = [NSString stringWithFormat:@"%1lx",(unsigned long)(1000000 + (arc4random() % 90000000))];
    NSInteger needLen = 8 - valueString.length;
    for (NSInteger i = 0; i < needLen; i ++) {
        valueString = [@"0" stringByAppendingString:valueString];
    }
    return [@"MK_" stringByAppendingString:valueString];
}

@end
