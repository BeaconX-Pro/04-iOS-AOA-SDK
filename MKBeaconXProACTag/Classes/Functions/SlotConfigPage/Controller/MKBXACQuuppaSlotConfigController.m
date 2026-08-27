//
//  MKBXACQuuppaSlotConfigController.m
//  MKBeaconXProACTag_Example
//
//  Created by aa on 2026/8/26.
//  Copyright © 2026 MOKO. All rights reserved.
//

#import "MKBXACQuuppaSlotConfigController.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKBaseTableView.h"
#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"
#import "UITableView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTableSectionLineHeader.h"

#import "MKBXACQuuppaSlotConfigModel.h"

#import "MKBXACQuuppaSlotConfigAdvCell.h"

@interface MKBXACQuuppaSlotConfigController ()<UITableViewDelegate,
UITableViewDataSource,
MKBXACQuuppaSlotConfigAdvCellDelegte>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKBXACQuuppaSlotConfigModel *dataModel;

@end

@implementation MKBXACQuuppaSlotConfigController

- (void)dealloc {
    NSLog(@"MKBXACQuuppaSlotConfigController销毁");
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
    //本页面禁止右划退出手势
    self.navigationController.interactivePopGestureRecognizer.enabled = NO;
    [self readDatasFromDevice];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.navigationController.interactivePopGestureRecognizer.enabled = YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self loadSectionDatas];
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_bxa_popToRootViewControllerNotification" object:nil];
}

- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        return 130.f;
    }
    if (indexPath.section == 1) {
        return 130.f;
    }
    return 0.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 10.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *headerView = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    headerView.headerModel = self.headerList[section];
    return headerView;
}

#pragma mark - UITableViewDataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.headerList.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.section0List.count;
    }
    if (section == 1) {
        return self.section1List.count;
    }
    
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        MKBXACQuuppaSlotConfigAdvCell *cell = [MKBXACQuuppaSlotConfigAdvCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    MKBXACQuuppaSlotConfigAdvCell *cell = [MKBXACQuuppaSlotConfigAdvCell initCellWithTableView:tableView];
    cell.dataModel = self.section1List[indexPath.row];
    cell.delegate = self;
    return cell;
}

#pragma mark - MKBXACQuuppaSlotConfigAdvCellDelegte

- (void)bxa_quuppaSlotConfigAdvCell_intervalChanged:(NSInteger)index interval:(NSInteger)interval {
    if (index == 0) {
        //AQ1(2402MHz)
        self.dataModel.advInterval1 = interval;
        MKBXACQuuppaSlotConfigAdvCellModel *cellModel = self.section0List[0];
        cellModel.advInterval = interval;
        return;
    }
    if (index == 1) {
        //AQ2(2481MHz)
        self.dataModel.advInterval2 = interval;
        MKBXACQuuppaSlotConfigAdvCellModel *cellModel = self.section1List[0];
        cellModel.advInterval = interval;
        return;
    }
}

- (void)bxa_quuppaSlotConfigAdvCell_txPowerChanged:(NSInteger)index txPower:(NSInteger)txPower {
    if (index == 0) {
        //AQ1(2402MHz)
        self.dataModel.advTxPower1 = txPower;
        MKBXACQuuppaSlotConfigAdvCellModel *cellModel = self.section0List[0];
        cellModel.advTxPower = txPower;
        return;
    }
    if (index == 1) {
        //AQ2(2481MHz)
        self.dataModel.advTxPower2 = txPower;
        MKBXACQuuppaSlotConfigAdvCellModel *cellModel = self.section1List[0];
        cellModel.advTxPower = txPower;
        return;
    }
}

#pragma mark - interface
- (void)readDatasFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self updateValues];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)saveDataToDevice {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - updateValues
- (void)updateValues {
    MKBXACQuuppaSlotConfigAdvCellModel *advModel1 = self.section0List[0];
    advModel1.advInterval = self.dataModel.advInterval1;
    advModel1.advTxPower = self.dataModel.advTxPower1;
    
    MKBXACQuuppaSlotConfigAdvCellModel *advModel2 = self.section1List[0];
    advModel2.advInterval = self.dataModel.advInterval2;
    advModel2.advTxPower = self.dataModel.advTxPower2;
    
    [self.tableView reloadData];
}

#pragma mark - loadSectionDatas
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    
    for (NSInteger i = 0; i < 2; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKBXACQuuppaSlotConfigAdvCellModel *cellModel = [[MKBXACQuuppaSlotConfigAdvCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Adv parameters (2402MHz)";
    
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKBXACQuuppaSlotConfigAdvCellModel *cellModel = [[MKBXACQuuppaSlotConfigAdvCellModel alloc] init];
    cellModel.index = 1;
    cellModel.msg = @"Adv parameters (2481MHz)";
    
    [self.section1List addObject:cellModel];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"ADVERTISEMENT";
    [self.rightButton setImage:LOADICON(@"MKBeaconXProACTag", @"MKBXACQuuppaSlotConfigController", @"bxa_slotSaveIcon.png") forState:UIControlStateNormal];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-(kSafeAreaHeight + 49));
    }];
}

#pragma mark - getter
- (MKBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[MKBaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        
        _tableView.backgroundColor = RGBCOLOR(242, 242, 242);
    }
    return _tableView;
}

- (NSMutableArray *)section0List {
    if (!_section0List) {
        _section0List = [NSMutableArray array];
    }
    return _section0List;
}

- (NSMutableArray *)section1List {
    if (!_section1List) {
        _section1List = [NSMutableArray array];
    }
    return _section1List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKBXACQuuppaSlotConfigModel *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKBXACQuuppaSlotConfigModel alloc] init];
    }
    return _dataModel;
}



@end
