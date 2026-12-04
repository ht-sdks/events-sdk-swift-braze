// swift-tools-version:5.9

import PackageDescription

let brazeKit: Target.Dependency = .product(
    name: "BrazeKit",
    package: "braze-swift-sdk",
    condition: .when(platforms: [.iOS, .tvOS, .macCatalyst, .visionOS])
)

let package = Package(
    name: "HightouchBraze",
    platforms: [
        .macOS("10.15"),
        .iOS("13.0"),
        .tvOS("12.0"),
        .macCatalyst("13.0"),
        .watchOS("7.1")
    ],
    products: [
        .library(name: "HightouchBraze", targets: ["HightouchBraze"])
    ],
    dependencies: [
        .package(url: "https://github.com/ht-sdks/events-sdk-swift.git", from: "2.0.0"),
        .package(url: "https://github.com/braze-inc/braze-swift-sdk", "12.0.0"..<"19.0.0"),
    ],
    targets: [
        .target(
            name: "HightouchBraze",
            dependencies: [.product(name: "Hightouch", package: "events-sdk-swift"), brazeKit]),
        .testTarget(
            name: "HightouchBraze-Tests",
            dependencies: ["HightouchBraze", .product(name: "Hightouch", package: "events-sdk-swift"), brazeKit]),
    ]
)
