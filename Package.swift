// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WWDC24AnimatedText",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "WWDC24AnimatedText",
            targets: ["WWDC24AnimatedText"]
        ),
    ],
    targets: [
        .target(
            name: "WWDC24AnimatedText",
            path: "Sources/AnimatedText"
        ),
        .target(
            name: "WWDC24AnimatedTextExamples",
            dependencies: ["WWDC24AnimatedText"],
            path: "Examples"
        ),
    ]
)
