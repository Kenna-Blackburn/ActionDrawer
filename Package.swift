// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "ActionDrawer",
    platforms: [.macOS(.v26), .iOS(.v26)],
    products: [
        .library(
            name: "RawToolKit",
            targets: ["RawToolKit"],
        ),
        .library(
            name: "ActionDrawer",
            targets: ["ActionDrawer"],
        ),
    ],
    targets: [
        .target(
            name: "RawToolKit",
        ),
        .target(
            name: "ActionDrawer",
            dependencies: ["RawToolKit"],
        ),
        .executableTarget(
            name: "Client",
            dependencies: [
                "RawToolKit",
                "ActionDrawer",
            ]
        )
    ],
)
