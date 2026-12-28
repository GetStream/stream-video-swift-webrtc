// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "StreamWebRTC",
    platforms: [
      .iOS(.v13),
      .macOS(.v11)
    ],
    products: [
        .library(
            name: "StreamWebRTC",
            targets: ["StreamWebRTC"]
        ),
        .library(
            name: "StreamWebRTCAudioOnly",
            targets: ["StreamWebRTCAudioOnly"]
        ),
    ],
    dependencies: [ ],
    targets: [
        .binaryTarget(
            name: "StreamWebRTC",
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.11/StreamWebRTC.xcframework.zip",
            checksum: "7241ce3f4ea7355e8fd0198a3d2e3b4cffbee9095a5d8b0e8240164449dbbfc2"
        ),
        .binaryTarget(
            name: "StreamWebRTCAudioOnly",
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.11/StreamWebRTCAudioOnly.xcframework.zip",
            checksum: "1045f06038c99f0ac409468050b3288265cd28078920565105a8284b64833011"
        ),
    ]
)
