//
//  MKBXACScanQuuppaCell.h
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKBXACScanQuuppaCellModel : NSObject

@property (nonatomic, copy)NSString *devType;

@end

@interface MKBXACScanQuuppaCell : MKBaseCell

@property (nonatomic, strong)MKBXACScanQuuppaCellModel *dataModel;

+ (MKBXACScanQuuppaCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
