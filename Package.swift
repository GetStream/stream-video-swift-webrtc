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
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.12/StreamWebRTC.xcframework.zip",
            checksum: "c0c87bf10273bbe8da3be6bd1577f8e3d80c62f523b5dcf246b98d3d465ca87e"
        ),
        .binaryTarget(
            name: "StreamWebRTCAudioOnly",
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.12/StreamWebRTCAudioOnly.xcframework.zip",
            checksum: "cade9c7736db2a8fca0795ff17d82e7b9273c6108bab480dc569d59aa9d30ae4"
        ),
    ]
)
