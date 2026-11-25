// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "push",
    platforms: [
        .iOS("13.0"),
        .macOS("10.15"),
    ],
    products: [
        .library(name: "push", targets: ["push"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "push_pigeon",
            path: "Sources/push_pigeon",
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/push_pigeon")]
        ),
        .target(
            name: "push",
            dependencies: ["push_pigeon"],
            path: "Sources/push"
        ),
    ]
)
