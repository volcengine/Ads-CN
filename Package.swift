// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Public"

let package = Package(
    name: "Ads-CN",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "BUAdSDK",
            targets: ["AdSDK"]
        ),
        .library(
            name: "CSJMediation",
            targets: ["CSJMediation"]
        ),
        .library(
            name: "BUAdLive",
            targets: ["AdLive"]
        ),
        .library(
            name: "BUAdTestMeasurement",
            targets: ["AdTestMeasurement"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "BUAdSDK",
            url: "\(mainURL)/BUAdSDK/7.9.0.6/BUAdSDK.zip",
            checksum: "9d0d4074f9c081293becdf144648b8d20ea7ae2cd05fbf92e9ad443a93fc9b1d"
        ),
        .binaryTarget(
            name: "BUAdLive",
            url: "\(mainURL)/BUAdLive/7.9.0.6/BUAdLive.zip",
            checksum: "6b1dd2e2bd54572f9bcb8fa49e19153c60c620c55ca85d38c0bdda134d05d547"
        ),
        .binaryTarget(
            name: "CSJMediation",
            url: "\(mainURL)/CSJMediation/7.9.0.6/CSJMediation.zip",
            checksum: "7ca54d4d3d1b3a8cc47dc1b539332068021d7466214ba2cb78e53b43d7bfbb71"
        ),
        .binaryTarget(
            name: "BUAdTestMeasurement",
            url: "\(mainURL)/BUAdTestMeasurement/7.9.0.6/BUAdTestMeasurement.zip",
            checksum: "d127b1e9352139541e016744d0ea0ee7ad6ea238663bee2400da3d5a6e05fe00"
        ),
        .binaryTarget(
            name: "TTSDKCore",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKCore.xcframework.zip",
            checksum: "8132244efc08c24f1246d4323f3c038bc166738e3f4f125202170224a0828b5a"
        ),
        .binaryTarget(
            name: "TTSDKLiveBase",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKLiveBase.xcframework.zip",
            checksum: "5b33ebb65246ec4ca9431029b83cdbe3f78b9ef339a1a2d330293e5f4e1214ed"
        ),
        .binaryTarget(
            name: "TTSDKLivePlayerLite",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKLivePlayerLite.xcframework.zip",
            checksum: "5a8eeed98ea52a87845c5f52c4f7e3b8279a11cf994a0796f7b3ea522f918ed2"
        ),
        .binaryTarget(
            name: "TTSDKLivePullVolcLog",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKLivePullVolcLog.xcframework.zip",
            checksum: "b8518156d304ea555537b93eb23cecbc1f095954713fc77dacd0d108132058dc"
        ),
        .binaryTarget(
            name: "TTSDKPlayerCoreLiveLite",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKPlayerCoreLiveLite.xcframework.zip",
            checksum: "fb17e01f003b5746c17d8b7dfe3dcb7a8bd3cec9180a1b04a3326d6ea5a0cd69"
        ),
        .binaryTarget(
            name: "TTSDKReachability",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKReachability.xcframework.zip",
            checksum: "8c14d7d6818bac708ab5a6fdd5c48e36abcc48a91d51441039e4016fb952022f"
        ),
        .binaryTarget(
            name: "TTSDKStrategyLite",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKStrategyLite.xcframework.zip",
            checksum: "6f743e3c1b5937ddd5dfdbcdde582fb6d051b32aca4a8620e349534bfeb1cde4"
        ),
        .binaryTarget(
            name: "TTFFmpeg",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTFFmpeg.xcframework.zip",
            checksum: "0e8719f9c88f2c7b78ece2eb84b9400053b8735d97a304c0a4f6016cba2ded12"
        ),
        .binaryTarget(
            name: "TTSDKTTFFmpegLiveLite",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKTTFFmpegLiveLite.xcframework.zip",
            checksum: "6d6da337d2dd18c5fb810defed07c2300e93a950942fce786ee66105e35da3fb"
        ),
        .binaryTarget(
            name: "TTSDKVolcLog",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/TTSDKVolcLog.xcframework.zip",
            checksum: "18e53274d85a1e3dd76e5b0be61f32f398aa1b03bb814923a668d5d85103b379"
        ),
        .binaryTarget(
            name: "VolcBaseLog",
            url: "\(mainURL)/BUTTSDKFramework/1.48.2.3-premium/VolcBaseLog.xcframework.zip",
            checksum: "4bc1df6aa8084caeb323a75d23a886eeeba2081a1b24525114b80890e1b0ebbd"
        ),
        .target(
            name: "AdSDK",
            dependencies: ["BUAdSDK"],
            resources: [
                .copy("CSJAdSDK.bundle")
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("MapKit"),
                .linkedFramework("WebKit"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("AdSupport"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("StoreKit"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("Accelerate"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("JavaScriptCore"),
                .linkedFramework("Security"),
                .linkedFramework("CoreImage"),
                .linkedFramework("ImageIO"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreText"),
                .linkedFramework("SpriteKit"),
                .linkedFramework("AppTrackingTransparency"),
                .linkedFramework("DeviceCheck"),
                .linkedFramework("CoreML"),
                .linkedFramework("CoreHaptics"),
                .linkedLibrary("c++"),
                .linkedLibrary("resolv"),
                .linkedLibrary("z"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("bz2"),
                .linkedLibrary("xml2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("c++abi")
            ]
        ),
        .target(
            name: "AdLive",
            dependencies: ["BUAdLive", "TTSDKCore", "TTSDKLiveBase", "TTSDKLivePlayerLite", "TTSDKLivePullVolcLog", "TTSDKPlayerCoreLiveLite", "TTSDKReachability", "TTSDKStrategyLite", "TTFFmpeg", "TTSDKTTFFmpegLiveLite", "TTSDKVolcLog", "VolcBaseLog"],
            resources: [
                .copy("VeLive.bundle"),
                .copy("ttplayer.metallib")
            ],
            linkerSettings: [
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("MetalKit"),
                .linkedFramework("OpenAL"),
                .linkedFramework("VideoToolbox"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("MetricKit"),
                .linkedFramework("CoreTelephony"),
                .linkedLibrary("stdc++"),
                .linkedLibrary("z"),
                .linkedLibrary("xml2")
            ]
        ),
        .target(
            name: "AdTestMeasurement",
            dependencies: ["BUAdTestMeasurement"],
            resources: [
                .copy("BUAdTestMeasurement.bundle")
            ]
        ),
        .testTarget(
            name: "Ads-CNTests",
            dependencies: ["AdSDK"]
        )
    ]
)
