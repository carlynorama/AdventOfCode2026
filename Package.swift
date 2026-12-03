// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdventOfCode2026_Public",
    platforms: [.macOS(.v26)],
    products: [
        .library(name: "aocBaseLib", targets: ["aocBaseLib"])
    ],
    dependencies: [
        //.package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
        //.package(url: "https://github.com/swiftlang/swift-markdown.git", branch: "main"),
        .package(url: "https://github.com/apple/pkl-swift", from: "0.8.2"),
        //.package(url: "https://github.com/elementary-swift/elementary.git", from: "0.6.0"),
    ],
    targets: [
        .target(
            name: "aocBaseLib",
            dependencies: [
                //.product(name: "Markdown", package: "swift-markdown"),
                .product(name: "PklSwift", package: "pkl-swift"),
                //.product(name: "Elementary", package: "elementary")
            ],
        ),
        .executableTarget(
            name: "aoc2026",
            dependencies: [
                "aocBaseLib",
            ],
            // swiftSettings: [
            //     .enableUpcomingFeature("ApproachableConcurrency"),
            // ],
        ),
        .testTarget(
            name: "aoc2026Tests",
            dependencies: ["aocBaseLib"],
            // swiftSettings: [
            //     .enableUpcomingFeature("ApproachableConcurrency"),
            // ],
        ),
    ]
)
