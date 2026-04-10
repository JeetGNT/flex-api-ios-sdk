// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "flex-api-ios-sdk",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "CybersourceFlexSDK",
            targets: ["CybersourceFlexSDK"]
        ),
    ],
    targets: [
        .target(
            name: "CybersourceFlexSDKObjC",
            path: "Sources/CybersourceFlexSDKObjC",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("Security"),
            ]
        ),
        .target(
            name: "CybersourceFlexSDK",
            dependencies: ["CybersourceFlexSDKObjC"],
            path: "flex-api-ios-sdk",
            exclude: [
                "Info.plist",
                "flex-api-ios-sdk.h",
                "module.modulemap",
                "ProjectModule",
                "Internal/RSA",
                "Shared/AesGcm",
            ]
        ),
        .testTarget(
            name: "CybersourceFlexSDKTests",
            dependencies: ["CybersourceFlexSDK"],
            path: "flex-api-ios-sdkTests",
            exclude: [
                "Info.plist",
                "ProjectModule",
                "Shared/AesGcm",
            ],
            resources: [
                .copy("rsa_public_key"),
                .copy("Shared/JWE/Helpers/TestKeys.plist"),
            ]
        ),
    ]
)
