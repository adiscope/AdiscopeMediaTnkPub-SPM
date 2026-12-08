// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdiscopeMediaTnkPub",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AdiscopeMediaTnkPub",
            targets: ["AdiscopeMediaTnkPubTarget"]
        ),
    ],
    targets: [
        .target(
            name: "AdiscopeMediaTnkPubTarget",
            dependencies: [
                .target(name: "AdiscopeMediaTnkPub"),
                .target(name: "TnkPubSdk"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AdiscopeMediaTnkPub",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SPM/releases/download/5.7.0-rc.1/AdiscopeMediaTnkPub.xcframework.zip",
            checksum: "f175813c6a2e3723fb3a73f59d7c8e3c0eb13acdb5c1d75953aac0b7e0cdf72a"
        ),
        .binaryTarget(
            name: "TnkPubSdk",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SPM/releases/download/5.7.0-rc.1/TnkPubSdk.xcframework.zip",
            checksum: "202f95101e7f4153f6922825464c7292719cc01a754a06dfb79529ba974163e2"
        ),
    ]
)
