//
//  MKBXACQuuppaSlotConfigModel.h
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKBXACQuuppaSlotConfigModel : NSObject

/*
 0: 10ms
 1: 20ms
 2: 50ms
 3: 100ms
 4: 200ms
 5: 250ms
 6: 333ms
 7: 500ms
 8: 1000ms
 9: 2000ms
 10: 5000ms
 11: 10000ms
 12: 20000ms
 13: 50000ms
 */
@property (nonatomic, assign)NSInteger advInterval1;

/*
 0:-40dBm
 1:-30dBm
 2:-20dBm
 3:-16dBm
 4:-12dBm
 5:-8dBm
 6:-4dBm
 7:0dBm
 8:3dBm
 9:4dBm
 */
@property (nonatomic, assign)NSInteger advTxPower1;

/*
 0: 10ms
 1: 20ms
 2: 50ms
 3: 100ms
 4: 200ms
 5: 250ms
 6: 333ms
 7: 500ms
 8: 1000ms
 9: 2000ms
 10: 5000ms
 11: 10000ms
 12: 20000ms
 13: 50000ms
 */
@property (nonatomic, assign)NSInteger advInterval2;

/*
 0:-40dBm
 1:-30dBm
 2:-20dBm
 3:-16dBm
 4:-12dBm
 5:-8dBm
 6:-4dBm
 7:0dBm
 8:3dBm
 9:4dBm
 */
@property (nonatomic, assign)NSInteger advTxPower2;


- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
