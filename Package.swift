// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VibeMe",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "VibeMe",
            targets: ["VibeMe"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "VibeMe",
            dependencies: [],
            path: "Sources/VibeMe"
        )
    ]
)
