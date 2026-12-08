// swift-tools-version: 5.9

import PackageDescription

// ponytail: no FlutterFramework dependency — it needs Flutter 3.41+ and our floor is 3.29.
// Add it (and raise the floor) when Flutter stops resolving plugins without it.
let package = Package(
    name: "edge_telemetry_flutter",
    platforms: [
        .iOS("14.0")  // MetricKit diagnostic payloads (#27)
    ],
    products: [
        .library(name: "edge-telemetry-flutter", targets: ["edge_telemetry_flutter"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "edge_telemetry_flutter",
            dependencies: [],
            resources: [
                // Our own privacy manifest (#91) — never inherited from a dependency.
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
