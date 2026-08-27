//
//  MKBXACQuickSwitchModel.h
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2023/7/24.
//  Copyright © 2023 MOKO. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKBXACQuickSwitchModel : NSObject

@property (nonatomic, assign)BOOL passwordVerification;

/// BXP-A-C
@property (nonatomic, assign)BOOL trigger;

/// Quuppa
@property (nonatomic, assign)BOOL turnOffByButton;

/// Quuppa
@property (nonatomic, assign)BOOL resetByButton;

/// Quuppa
@property (nonatomic, assign)BOOL buttonTriggerAdv;

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
