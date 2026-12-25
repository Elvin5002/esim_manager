// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "esim_manager",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "esim-manager", targets: ["esim_manager"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "esim_manager",
            dependencies: []
        )
    ]
)
