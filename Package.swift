// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "RetailBrainSDK",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "RetailBrainSDKWrapper", targets: ["RetailBrainSDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/MappedIn/ios.git", exact: "6.4.0")
    ],
    targets: [
        .binaryTarget(
            name: "RetailBrainSDK",
            url: "https://github.com/p-kumar-bharti/brain-sdk-clone/releases/download/2.0.0/RetailBrainSDK.xcframework.zip",
            checksum: "82bd8545f5de518f61d4dea4227191f863d447f734e2d911c576f0225f3b1401"
        ),
        .target(
            name: "RetailBrainSDKWrapper",
            dependencies: [
                .target(name: "RetailBrainSDK"),
                .product(name: "Mappedin", package: "ios")
            ],
            path: "Sources/RetailBrainSDKWrapper"
        )
    ]
)
