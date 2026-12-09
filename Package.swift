// swift-tools-version: 6.1

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "PlayLoader",
    platforms: [
        .iOS("18.0")
    ],
    products: [
        .iOSApplication(
            name: "PlayLoader",
            targets: ["PlayLoader"],
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .barChart),
            accentColor: .presetColor(.teal),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "PlayLoader",
            dependencies: [
              "CodeSigning"  
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ]
        ),
        .target(
            name: "CodeSigning",
            swiftSettings: [
                .unsafeFlags(["-import-objc-header", "Sources/CodeSigning/umbrella-header.h"])
            ]
        )
    ]
)
