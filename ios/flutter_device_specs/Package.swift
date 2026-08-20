// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_device_specs",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-device-specs", targets: ["flutter_device_specs"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "flutter_device_specs",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
