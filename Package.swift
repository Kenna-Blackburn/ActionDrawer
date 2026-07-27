// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "ActionDrawer",
    platforms: [.macOS(.v26), .iOS(.v26)],
    products: [
        .library(
            name: "ToolKit",
            targets: ["ToolKit"],
        ),
        .library(
            name: "ActionDrawer",
            targets: ["ActionDrawer"],
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-protobuf.git", from: "1.27.0"),
    ],
    targets: [
        .target(
            name: "ToolKit",
            dependencies: [
                .product(name: "SwiftProtobuf", package: "swift-protobuf"),
                "Helpers",
            ],
        ),
        .target(
            name: "ActionDrawer",
            dependencies: [
                "Helpers",
                "ToolKit",
            ]
        ),
        
        .target(
            name: "Helpers",
        ),
        .executableTarget(
            name: "Client",
            dependencies: [
                "ToolKit",
                "ActionDrawer",
            ],
        ),
    ],
)
