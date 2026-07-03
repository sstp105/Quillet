// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "Quillet",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(
            name: "Quillet",
            path: "Sources/Quillet"
        )
    ]
)
