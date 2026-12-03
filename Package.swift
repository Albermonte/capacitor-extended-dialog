// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorExtendedDialog",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorExtendedDialog",
            targets: ["ExtendedDialogPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/SVGKit/SVGKit.git", from: "3.0.0")
    ],
    targets: [
        .target(
            name: "ExtendedDialogPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "SVGKit", package: "SVGKit")
            ],
            path: "ios/Sources/ExtendedDialogPlugin"),
        .testTarget(
            name: "ExtendedDialogPluginTests",
            dependencies: ["ExtendedDialogPlugin"],
            path: "ios/Tests/ExtendedDialogPluginTests")
    ]
)