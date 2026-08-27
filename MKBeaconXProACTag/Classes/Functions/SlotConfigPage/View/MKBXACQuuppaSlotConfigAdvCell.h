//
//  MKBXACQuuppaSlotConfigAdvCell.h
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKBXACQuuppaSlotConfigAdvCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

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
@property (nonatomic, assign)NSInteger advInterval;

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
@property (nonatomic, assign)NSInteger advTxPower;

@end


@protocol MKBXACQuuppaSlotConfigAdvCellDelegte <NSObject>

- (void)bxa_quuppaSlotConfigAdvCell_intervalChanged:(NSInteger)index interval:(NSInteger)interval;

- (void)bxa_quuppaSlotConfigAdvCell_txPowerChanged:(NSInteger)index txPower:(NSInteger)txPower;

@end

@interface MKBXACQuuppaSlotConfigAdvCell : MKBaseCell

@property (nonatomic, strong)MKBXACQuuppaSlotConfigAdvCellModel *dataModel;

@property (nonatomic, weak)id <MKBXACQuuppaSlotConfigAdvCellDelegte>delegate;

+ (MKBXACQuuppaSlotConfigAdvCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
