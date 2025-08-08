// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SpeedometerView",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "SpeedometerView", targets: ["SpeedometerView"]),
    ],
    dependencies: [
        .package(path: "../AppUI"),
        .package(path: "../Redux"),
    ],
    targets: [
        .target(
            name: "SpeedometerView",
            dependencies: [
                "AppUI",
                "Redux",
            ]
        ),
        .testTarget(
            name: "SpeedometerViewTests",
            dependencies: ["SpeedometerView"]
        ),
    ]
)
