// swift-tools-version:5.9
// Swift Package for the HiTechCloud Sender SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudSender",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudSender", targets: ["HiTechCloudSender"]),
    ],
    dependencies: [
        // CryptoKit on Apple platforms, swift-crypto (same API) on Linux
        .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"5.0.0"),
    ],
    targets: [
        .target(
            name: "HiTechCloudSender",
            dependencies: [.product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux]))],
            path: "swift/Sources/HiTechCloudSender"
        ),
        .testTarget(
            name: "HiTechCloudSenderTests",
            dependencies: ["HiTechCloudSender"],
            path: "swift/Tests/HiTechCloudSenderTests"
        ),
        .executableTarget(
            name: "HiTechCloudSenderExample",
            dependencies: ["HiTechCloudSender"],
            path: "swift/Examples/Basic"
        ),
    ]
)
