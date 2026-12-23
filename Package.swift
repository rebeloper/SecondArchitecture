// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "SecondArchitecture",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "SecondArchitecture", targets: ["SecondArchitecture"]),
        .library(name: "SecondArchitectureTesting", targets: ["SecondArchitectureTesting"]),
    ],
    targets: [
        .target(name: "SecondArchitecture"),
        .target(name: "SecondArchitectureTesting", dependencies: ["SecondArchitecture"]),
        .testTarget(name: "SecondArchitectureTests", dependencies: ["SecondArchitecture", "SecondArchitectureTesting"]),
        // Compiled the way a new Xcode 26 app is: main actor by default, approachable concurrency.
        // It checks the README's examples build in such an app.
        .testTarget(
            name: "AppStyleTests",
            dependencies: ["SecondArchitecture", "SecondArchitectureTesting"],
            swiftSettings: [
                .defaultIsolation(MainActor.self),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances"),
            ]
        ),
    ]
)
