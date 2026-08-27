//
//  MKBXACQuuppaSlotConfigModel.m
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import "MKBXACQuuppaSlotConfigModel.h"

#import "MKMacroDefines.h"

#import "MKBXACInterface.h"
#import "MKBXACInterface+MKBXACConfig.h"


@interface MKBXACQuuppaSlotConfigModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@property (nonatomic, strong)NSArray *intervalList;

@end

@implementation MKBXACQuuppaSlotConfigModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readAdvParams:0]) {
            [self operationFailedBlockWithMsg:@"Read Adv Parmas1 Error" block:failedBlock];
            return;
        }
        if (![self readAdvParams:1]) {
            [self operationFailedBlockWithMsg:@"Read Adv Parmas2 Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configAdvParams:0]) {
            [self operationFailedBlockWithMsg:@"Config Adv Params1 Error" block:failedBlock];
            return;
        }
        if (![self configAdvParams:1]) {
            [self operationFailedBlockWithMsg:@"Config Adv Params2 Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readAdvParams:(NSInteger)slotIndex {
    __block BOOL success = NO;
    [MKBXACInterface bxa_readQuuppaAdvModeParamWithSlotIndex:slotIndex sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        
        NSInteger advInterval = [self parseAdvInterval:[returnData[@"result"][@"advInteravl"] integerValue]];
        NSInteger advTxPower = [returnData[@"result"][@"txPower"] integerValue];
        
        if (slotIndex == 0) {
            self.advInterval1 = advInterval;
            self.advTxPower1 = advTxPower;
        } else {
            self.advInterval2 = advInterval;
            self.advTxPower2 = advTxPower;
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAdvParams:(NSInteger)slotIndex {
    __block BOOL success = NO;
    
    mk_bxa_txPower power = (slotIndex == 0 ? self.advTxPower1 : self.advTxPower2);
    NSInteger advInterval = (slotIndex == 0 ? self.advInterval1 : self.advInterval2);
    
    [MKBXACInterface bxa_configQuuppaAdvModeParam:slotIndex advInterval:[self.intervalList[advInterval] integerValue] txPower:power sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];

    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"ADVERTISEMENT"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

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
- (NSInteger)parseAdvInterval:(NSInteger)interval {
    if (interval == 10) {
        return 0;
    }
    if (interval == 20) {
        return 1;
    }
    if (interval == 50) {
        return 2;
    }
    if (interval == 100) {
        return 3;
    }
    if (interval == 200) {
        return 4;
    }
    if (interval == 250) {
        return 5;
    }
    if (interval == 333) {
        return 6;
    }
    if (interval == 500) {
        return 7;
    }
    if (interval == 1000) {
        return 8;
    }
    if (interval == 2000) {
        return 9;
    }
    if (interval == 5000) {
        return 10;
    }
    if (interval == 10000) {
        return 11;
    }
    if (interval == 20000) {
        return 12;
    }
    if (interval == 50000) {
        return 13;
    }
    return 0;
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("ADVERTISEMENTQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

- (NSArray *)intervalList {
    if (!_intervalList) {
        _intervalList = @[@"10",@"20",@"50",@"100",@"200",@"250",@"333",@"500",@"1000",@"2000",@"5000",@"10000",@"20000",@"50000"];
    }
    return _intervalList;
}

@end
