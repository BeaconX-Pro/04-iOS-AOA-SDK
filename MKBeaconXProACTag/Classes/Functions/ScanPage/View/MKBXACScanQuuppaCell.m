//
//  MKBXACScanQuuppaCell.m
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import "MKBXACScanQuuppaCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"

@implementation MKBXACScanQuuppaCellModel

- (instancetype)init {
    if (self = [super init]) {
        self.devType = @"N/A";
    }
    return self;
}

@end

@interface MKBXACScanQuuppaCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *devTypeLabel;

@property (nonatomic, strong)UILabel *devTypeValueLabel;

@end

@implementation MKBXACScanQuuppaCell

+ (MKBXACScanQuuppaCell *)initCellWithTableView:(UITableView *)tableView {
    MKBXACScanQuuppaCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKBXACScanQuuppaCellIdenty"];
    if (!cell) {
        cell = [[MKBXACScanQuuppaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKBXACScanQuuppaCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.devTypeLabel];
        [self.contentView addSubview:self.devTypeValueLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(22.f);
        make.right.mas_equalTo(-10.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15).lineHeight);
    }];
    [self.devTypeLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.msgLabel.mas_left);
        make.right.mas_equalTo(self.contentView.mas_centerX).mas_offset(-2.f);
        make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(5.f);
        make.height.mas_equalTo(MKFont(12.f).lineHeight);
    }];
    [self.devTypeValueLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.contentView.mas_centerX);
        make.right.mas_equalTo(-15.f);
        make.centerY.mas_equalTo(self.devTypeLabel.mas_centerY);
        make.height.mas_equalTo(MKFont(12.f).lineHeight);
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKBXACScanQuuppaCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKBXACScanQuuppaCellModel.class]) {
        return;
    }
    self.devTypeValueLabel.text = [@"0x" stringByAppendingString:SafeStr(_dataModel.devType)];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.font = MKFont(15.f);
        _msgLabel.text = @"Device info";
    }
    return _msgLabel;
}

- (UILabel *)devTypeLabel {
    if (!_devTypeLabel) {
        _devTypeLabel = [self createLabel];
        _devTypeLabel.text = @"Dev Type";
    }
    return _devTypeLabel;
}

- (UILabel *)devTypeValueLabel {
    if (!_devTypeValueLabel) {
        _devTypeValueLabel = [self createLabel];
    }
    return _devTypeValueLabel;
}

- (UILabel *)createLabel {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = RGBCOLOR(184, 184, 184);
    label.textAlignment = NSTextAlignmentLeft;
    label.font = MKFont(10.f);
    return label;
}

@end
