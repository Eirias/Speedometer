// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AppUI",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "AppUI", targets: ["Assets", "DesignSystem"]),
    ],
    targets: [
        .target(
            name: "DesignSystem",
            dependencies: [
                "Assets"
            ]
        ),
        .target(
            name: "Assets",
            resources: [
                .process("Resources")
            ]
        ),
    ]
)
