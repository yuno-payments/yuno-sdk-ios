// swift-tools-version: 5.6

import PackageDescription

let package = Package(
    name: "SdkPayments",
    defaultLocalization: "en",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "SdkPayments",
            targets: ["SdkPayments"]),
        .library(
            name: "SdkPayments-Static",
            targets: ["SdkPayments-Static"]),
        .library(
            name: "SdkAntifraudClearsale",
            targets: ["SdkAntifraudClearsaleWrapper", "SdkAntifraudClearsaleTarget"]),
        .library(
            name: "SdkAntifraudKoin",
            targets: ["SdkAntifraudKoinWrapper", "SdkAntifraudKoinTarget"]),
        .library(
            name: "SdkPaymentsNetcetera",
            targets: ["SdkPaymentsNetceteraWrapper", "SdkPaymentsNetceteraTarget"]),
        .library(
            name: "SdkAntifraudRiskified",
            targets: ["SdkAntifraudRiskifiedWrapper", "SdkAntifraudRiskifiedTarget"])
    ],
    dependencies: [
        .package(url: "https://github.com/netceteragroup/ios-3ds-sdk-spm", "2.7.0"..<"2.8.0")
    ],
    targets: [
        .binaryTarget(
            name: "SdkPayments",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/3.4.0/SdkPayments_SPM.xcframework.zip",
            checksum: "41d97e2bddcc971f6a566606f1d4cc01c4ba814fba8226b524492d3e48e6d8ae"
        ),
        .binaryTarget(
            name: "SdkPayments-Static",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/3.4.0/SdkPayments-Static.xcframework.zip",
            checksum: "2298f43e12f7ac19fe9095682b79603c8a645e879739d8b746bdaddbaeb29286"
        ),
        .target(
            name: "SdkAntifraudClearsaleWrapper",
            dependencies: [
                "SdkAntifraudClearsale",
                "CSBehavior"
            ],
            path: "SdkAntifraudClearsaleWrapper",
            publicHeadersPath: "include"
        ),
        .target(
            name: "SdkAntifraudClearsaleTarget",
            path: "SdkAntifraudClearsaleTarget"
        ),
        .binaryTarget(
            name: "SdkAntifraudClearsale",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/sdkantifraudclearsale-1.0.0/SdkAntifraudClearsale.xcframework.zip",
            checksum: "fce14f9b759b90a8e1e6412f9d7f2242522a81895b1745a7327aa997a29bcdef"
        ),
        .binaryTarget(
            name: "CSBehavior",
            url: "https://device.clearsale.com.br/ios/CSBehavior.xcframework-5.1.1.zip",
            checksum: "3594a6cf7c4fb9a1db162a94e8cea814f59370c736da9b8bf48715a63866f986"
        ),
        .target(
            name: "SdkAntifraudKoinWrapper",
            dependencies: [
                "SdkAntifraudKoin",
                "KoinFingerprint"
            ],
            path: "SdkAntifraudKoinWrapper",
            publicHeadersPath: "include"
        ),
        .target(
            name: "SdkAntifraudKoinTarget",
            path: "SdkAntifraudKoinTarget"
        ),
        .binaryTarget(
            name: "SdkAntifraudKoin",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/sdkantifraudkoin-1.0.0/SdkAntifraudKoin.xcframework.zip",
            checksum: "efbaf72ae0ef7b02a663e32f6467f9484e009b4bd3e8ed37f40d8034c08204be"
        ),
        .binaryTarget(
            name: "KoinFingerprint",
            url: "https://github.com/koinlatam/ios-sdk/archive/refs/tags/1.8.0.zip",
            checksum: "4f0c23cef9a20628509791628e9f69beb9c197911f945c91bc027eaf61d3f23b"
        ),
        .target(
            name: "SdkPaymentsNetceteraWrapper",
            dependencies: [
                "SdkPaymentsNetcetera",
                .product(name: "ThreeDS_SDK", package: "ios-3ds-sdk-spm")
            ],
            path: "SdkPaymentsNetceteraWrapper",
            publicHeadersPath: "include"
        ),
        .target(
            name: "SdkPaymentsNetceteraTarget",
            path: "SdkPaymentsNetceteraTarget"
        ),
        .binaryTarget(
            name: "SdkPaymentsNetcetera",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/sdkpaymentsnetcetera-1.1.0/SdkPaymentsNetcetera.xcframework.zip",
            checksum: "aa7e92d596e1e19659b310283d9f6e676df70136dd1394acec5c8bfa30e87172"
        ),
        .target(
            name: "SdkAntifraudRiskifiedWrapper",
            dependencies: [
                "SdkAntifraudRiskified",
                "RiskifiedBeacon"
            ],
            path: "SdkAntifraudRiskifiedWrapper",
            publicHeadersPath: "include"
        ),
        .target(
            name: "SdkAntifraudRiskifiedTarget",
            path: "SdkAntifraudRiskifiedTarget"
        ),
        .binaryTarget(
            name: "SdkAntifraudRiskified",
            url: "https://github.com/yuno-payments/yuno-sdk-ios/releases/download/sdkantifraudriskified-1.0.0/SdkAntifraudRiskified.xcframework.zip",
            checksum: "b6160354cb05a57e1a4abe5f35fb72ef1528572be7d8237ddb6bc31b93678c0c"
        ),
        .binaryTarget(
            name: "RiskifiedBeacon",
            url: "https://github.com/Riskified/riskified_ios_sdk/archive/refs/tags/1.6.4.zip",
            checksum: "f531a5d9cf48b8c50d5d6194913db4a7028ad9f4a36324b4f87f28c8878d0b49"
        )
    ]
)
