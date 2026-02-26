// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AnimatedText",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "AnimatedText",
            targets: ["AnimatedText"]
        ),
    ],
    targets: [
        .target(
            name: "AnimatedText"
        ),
        .target(
            name: "AnimatedTextExamples",
            dependencies: ["AnimatedText"],
            path: "Examples"
        ),
    ]
)
