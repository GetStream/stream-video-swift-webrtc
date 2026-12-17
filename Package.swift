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
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.8/StreamWebRTC.xcframework.zip",
            checksum: "c92ccb88d53ed338bab1667cadb6f3adcb25403a880e38adfecca3f9b2eac282"
        ),
        .binaryTarget(
            name: "StreamWebRTCAudioOnly",
            url: "https://github.com/GetStream/stream-video-swift-webrtc/releases/download/156.0.8/StreamWebRTCAudioOnly.xcframework.zip",
            checksum: "e5a25d8be01f995d131ccf2e372f6dd7478384aa502ef780311bce8a7cdadb4d"
        ),
    ]
)
