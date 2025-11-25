// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "Vacuum",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "Vacuum", targets: ["Vacuum"])
    ],
    targets: [
        .executableTarget(
            name: "Vacuum",
            path: "Sources"
        )
    ]
)
