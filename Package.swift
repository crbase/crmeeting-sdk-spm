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
            checksum: "ab4ddc328d0b302f4ccb0d31715df3b6fb4777ef0cc77e6c8304b111caa00347"
        )
    ]
)
