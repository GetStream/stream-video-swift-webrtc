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
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.10/StreamWebRTC.xcframework.zip",
            checksum: "b94766e9f7ff4790d41ece88ab55dee99133135afeec68ea3f3790415726c741"
        ),
        .binaryTarget(
            name: "StreamWebRTCAudioOnly",
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.10/StreamWebRTCAudioOnly.xcframework.zip",
            checksum: "fd1dcbdde06009c722e563c987269898bcba4cb0ee69c09939e6ca4b0a7f6acc"
        ),
    ]
)
