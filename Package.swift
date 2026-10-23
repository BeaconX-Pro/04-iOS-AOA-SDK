// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKBeaconXProACTag",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "MKBeaconXProACTag",
            targets: ["MKBeaconXProACTag"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.18"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.14"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBeaconXCustomUI.git", from: "1.0.17"),
    ],
    targets: [
        .target(
            name: "MKBeaconXProACTag",
            dependencies: [
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                "MKBeaconXCustomUI",
            ],
            path: "MKBeaconXProACTag",
            exclude: [
                "Classes/Functions/UpdatePage",  // NordicDFU 4.16.0 无 SPM
                "Classes/Vendor/CTMediator",
                "Classes/Vendor/HHTransition",
                "Classes/Vendor/MLInputDodger",
            ],
            sources: ["Classes"],
            resources: [.process("Assets")],
            publicHeadersPath: "Classes/PublicHeaders",
            cSettings: [
                .headerSearchPath("Classes"),
                .headerSearchPath("Classes/ConnectManager"),
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/AccelerationPage/Controller"),
                .headerSearchPath("Classes/Functions/AccelerationPage/Model"),
                .headerSearchPath("Classes/Functions/AccelerationPage/View"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/PowerConfigPage/Controller"),
                .headerSearchPath("Classes/Functions/PowerConfigPage/Model"),
                .headerSearchPath("Classes/Functions/PowerConfigPage/View"),
                .headerSearchPath("Classes/Functions/QuickSwitchPage/Controller"),
                .headerSearchPath("Classes/Functions/QuickSwitchPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/Adopter"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SettingPage/Controller"),
                .headerSearchPath("Classes/Functions/SettingPage/Model"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Controller"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Model"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/View"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Vendor/CTMediator"),
                .headerSearchPath("Classes/Vendor/HHTransition"),
                .headerSearchPath("Classes/Vendor/MLInputDodger"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
