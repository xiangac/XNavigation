// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "XNavigation",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "XNavigation", targets: ["XNavigation"]),
    ],
    targets: [
        .target(
            name: "XNavigation",
            swiftSettings: [
                .swiftLanguageMode(.v5),
            ]
        ),
    ]
)
