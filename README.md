# BXP-A-C iOS Software Development Kit Guide

* This SDK only support devices based on BXP-A-C.

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.For ease of understanding, let’s take a look at the related classes and the relationships between them.

`MKBXACCentralManager`：global manager, check system’s bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKBXACInterface`: When the device is successfully connected, the device data can be read through the interface in `MKBXACInterface `;

`MKBXACInterface+MKBXACConfig`: When the device is successfully connected, you can configure the device data through the interface in `MKBXACInterface + MKBXACConfig `;


## Scanning Stage

in this stage, `MKBXACCentralManager` will scan and analyze the advertisement data of BXP-A-C devices.

```
[MKBXACCentralManager shared].delegate = self;

- (void)mk_bxa_receiveBeacon:(MKBXACBaseBeacon *)beacon;
```


## Connection Stage

The device broadcast information includes whether a password is required when connecting.

1.Enter the password to connect, then call the following method to connect:
`connectPeripheral:password:sucBlock:failedBlock:`
2.You do not need to enter a password to connect, call the following method to connect:
`connectPeripheral:sucBlock:failedBlock:`


# Get Started

### Development environment:

* Xcode9+， due to the DFU and Zip Framework based on Swift4.0, so please use Xcode9 or high version to develop;
* iOS14, we limit the minimum iOS system version to 18.0；

### Import to Project

Swift Package Manager

MKBeaconXProACTag is available through Swift Package Manager. To install it, simply add the following line to your Package.swift dependencies:

```swift
.package(url: "https://github.com/BeaconX-Pro/04-iOS-AOA-SDK.git", from: "0.0.1")
```

Or add it via Xcode: File → Add Packages... and enter the repository URL.

Then import the SDK header:

```objc
#import <MKBeaconXProACTag/MKBXACSDK.h>
```

## Start Developing

### Get sharedInstance of Manager

First of all, the developer should get the sharedInstance of Manager:

```
MKBXACCentralManager *manager = [MKBXACCentralManager shared];
```

#### 1.Start scanning task to find devices around you,please follow the steps below:

* 1.Set the scan delegate and complete the related delegate methods.

```
manager.delegate = self;
```

* 2.you can start the scanning task in this way:

```
[manager startScan];
```

* 3.at the sometime, you can stop the scanning task in this way:

```
[manager stopScan];
```

#### 2.Connect to device

The `MKBXACCentralManager ` contains the method of connecting the device.

```
/// Connect device function
/// @param peripheral peripheral
/// @param password Device connection password
/// @param sucBlock Success callback
/// @param failedBlock Failure callback
- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
                 password:(nonnull NSString *)password
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock;
```

```
/// Connect device function.
/// @param peripheral peripheral
/// @param sucBlock Success callback
/// @param failedBlock Failure callback
- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock;
```

#### 3.Get State

Through the manager, you can get the current Bluetooth status of the mobile phone, and the connection status of the device. If you want to monitor the changes of these two states, you can register the following notifications to achieve:

* When the Bluetooth status of the mobile phone changes，<font color=#FF0000 face="黑体">`mk_bxa_centralManagerStateChangedNotification`</font> will be posted.You can get status in this way:

```
[[MKBXACCentralManager shared] centralStatus];
```

* When the device connection status changes， <font color=#FF0000 face="黑体"> `mk_bxa_peripheralConnectStateChangedNotification` </font> will be posted.You can get the status in this way:

```
[MKBXACCentralManager shared].connectStatus;
```

#### 4.Monitoring device disconnect reason.

Register for <font color=#FF0000 face="黑体"> `mk_bxa_deviceDisconnectTypeNotification` </font> notifications to monitor data.

```
[[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(disconnectTypeNotification:)
                                                 name:@"mk_bxa_deviceDisconnectTypeNotification"
                                               object:nil];
```

```
- (void)disconnectTypeNotification:(NSNotification *)note {
    NSString *type = note.userInfo[@"type"];
}
```

#### 5.Monitor three-axis data

```
[[MKBXACCentralManager shared] notifyThreeAxisData:YES];
```

The data is posted through `mk_bxa_receiveThreeAxisDataNotification`.

# Change log

* 20250507 first version;
