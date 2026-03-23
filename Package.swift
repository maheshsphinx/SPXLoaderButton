// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SPXLoaderButton",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "SPXLoaderButton",
            targets: ["SPXLoaderButton"]
        ),
    ],
    targets: [
        .target(
            name: "SPXLoaderButton",
            path: "Sources/SPXLoaderButton"
        ),
        .testTarget(
            name: "SPXLoaderButtonTests",
            dependencies: ["SPXLoaderButton"],
            path: "Tests/SPXLoaderButtonTests"
        ),
    ]
)
