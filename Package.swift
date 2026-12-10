// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "crmeeting-sdk-spm",
    platforms: [
        .iOS("11.0")
    ],
    products: [
        .library(
            name: "CRMeetingSDK",
            targets: ["CRMeetingSDK"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CRMeetingSDK",
            url: "https://github.com/crbase/crmeeting-sdk-spm/releases/download/2.5.9/CRMeetingSDK.xcframework.zip",
            checksum: "e4707b8060c68f79982aedcbffc64eb346df3998ab5ddf29d3822803c3fc7238"
        )
    ]
)
